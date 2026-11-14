% 1. Trích xuất và định dạng dữ liệu (Xử lý đa chiều)
if exist('out', 'var') && (isprop(out, 'pos_L') || isfield(out, 'pos_L'))
    pos_L = out.pos_L;
    p1 = out.p1;
    p2 = out.p2;
    p3 = out.p3;
end
pos_L = squeeze(pos_L);
p1 = squeeze(p1);
p2 = squeeze(p2);
p3 = squeeze(p3);

% XOAY CHIỀU MA TRẬN 2D
% Nếu mảng đang nằm ngang [3 x 3001], ta dựng dọc lại thành [3001 x 3]
if size(pos_L, 1) == 3
    pos_L = pos_L'; 
    p1 = p1';       
    p2 = p2';       
    p3 = p3';       
end


% 2. Khởi tạo Figure
figure('Name', 'Three Dimensional Motion Diagram', 'Color', 'w', 'Position', [100, 100, 700, 550]);
hold on;
grid on;

% 3. Vẽ quỹ đạo 3D
plot3(pos_L(:,1), pos_L(:,2), pos_L(:,3), 'k-', 'LineWidth', 1.5);
plot3(p1(:,1), p1(:,2), p1(:,3), 'b-.', 'LineWidth', 1.5);
plot3(p2(:,1), p2(:,2), p2(:,3), 'r:', 'LineWidth', 2.0);
plot3(p3(:,1), p3(:,2), p3(:,3), 'g--', 'LineWidth', 1.5);

% Đánh dấu vị trí xuất phát
scatter3(pos_L(1,1), pos_L(1,2), pos_L(1,3), 40, 'k', 'filled');
scatter3(p1(1,1), p1(1,2), p1(1,3), 40, 'b', 'filled');
scatter3(p2(1,1), p2(1,2), p2(1,3), 40, 'r', 'filled');
scatter3(p3(1,1), p3(1,2), p3(1,3), 40, 'g', 'filled');

% 4. Thiết lập hệ trục tọa độ
xlabel('x(m)', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('y(m)', 'FontSize', 11, 'FontWeight', 'bold');
zlabel('h(m)', 'FontSize', 11, 'FontWeight', 'bold');

% Giới hạn trục tọa độ
xlim([-10 10]);
ylim([-10 10]);
zlim([0 30]);

% 5. Chú thích và Góc nhìn
legend('Leader', 'Follower 1', 'Follower 2', 'Follower 3', 'Location', 'northeast');
view([-45, 25]);
hold off;