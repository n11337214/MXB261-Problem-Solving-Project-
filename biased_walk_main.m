
close all; clear; clc;

cases = {
    [1/3, 1/3, 1/3]; 
    [2/3, 1/6, 1/6];
    [3/5, 3/10, 1/10];
    [3/5, 1/10, 3/10]
};

N_values = [100, 200];       
P_values = {1, 'rand'};      
L = 99;
for p_idx = 1:length(P_values)
    for n_idx = 1:length(N_values)
        P = P_values{p_idx};
        N = N_values(n_idx);

        figure;
        sgtitle(sprintf('Start=%s, N=%d', mat2str(P), N), 'FontSize', 14);
        for c = 1:4
            s = cases{c}(1); w = cases{c}(2); e = cases{c}(3);
            heights = biased_walk(N, P, s, w, e);

            subplot(2,2,c);
            bar(1:L, heights, 'k');
            xlabel('Column');
            ylabel('Height');
            title(sprintf('Case %d: s=%.2f, w=%.2f, e=%.2f', c, s, w, e));
            xlim([1 L]);
            ylim([0 max(heights)+1]);
        end
    end
end