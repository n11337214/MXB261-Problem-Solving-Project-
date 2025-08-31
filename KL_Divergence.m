

clear; clc; close all;


lambda = 4;
k = 0:15;


true_pmf = exp(-lambda) .* (lambda.^k) ./ factorial(k);


true_pmf = true_pmf / sum(true_pmf);


S = load("sampledata2025.mat");  


fn = fieldnames(S);       
data = S.(fn{1});         
data = round(data);      


sample_sizes = [10, 25, 50, 100, 175, 250];
n_repeats = 100;     
max_k = 15;


KL_means = zeros(size(sample_sizes));
KL_SE = zeros(size(sample_sizes));


for i = 1:length(sample_sizes)
    n = sample_sizes(i);
    KL_vals = zeros(n_repeats,1);

    for r = 1:n_repeats

        idx = randi(length(data), [n 1]);
        samples = data(idx);

        samples(samples > max_k) = max_k;


        emp_counts = histcounts(samples, -0.5:1:15.5);
        emp_pmf = emp_counts / sum(emp_counts);
        emp_pmf = max(emp_pmf, 1e-10);
        KL_vals(r) = sum(true_pmf .* log(true_pmf ./ emp_pmf));
    end
    KL_means(i) = mean(KL_vals);
    KL_SE(i) = std(KL_vals) / sqrt(n_repeats);
end

figure;
errorbar(sample_sizes, KL_means, KL_SE, '-o','LineWidth',1.5)
xlabel("Sample size")
ylabel("Mean KL divergence")
title("KL Divergence vs Sample Size")
grid on;

figure;
for i = 1:length(sample_sizes)
    n = sample_sizes(i);
    idx = randi(length(data), [n 1]);
    samples = data(idx);
    samples(samples > max_k) = max_k;

    emp_counts = histcounts(samples, -0.5:1:15.5);
    emp_pmf = emp_counts / sum(emp_counts);

    subplot(2,3,i)
    bar(k, [true_pmf(:), emp_pmf(:)], 'grouped')
    xlabel("k")
    ylabel("Probability")
    title(sprintf("Sample size = %d", n))
    legend("True PMF", "Empirical PMF")
end