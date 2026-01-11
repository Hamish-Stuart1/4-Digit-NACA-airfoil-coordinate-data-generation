%% stuff to input

% airfoil code

prompt_code = "NACA code: ";
naca_dig = input(prompt_code);

% chord length

prompt_chord = "Chord length: ";
chord = input(prompt_chord);

% number of points
prompt_num_pts = "Number of points: ";
num_pts = input(prompt_num_pts);

% closed or open trailing edge
whatisthis = -0.1015;

%% main calcs

% point #
points = 1:num_pts;

% make naca code a string
num_str = num2str(naca_dig);
digits = num_str - '0';

% max camber
max_camber = digits(1) / 100;
max_camber_pos = digits(2) / 10;

% thickness
thickness = (mod(naca_dig,100)) / 100;

% delta phi
d_phi = 90 / (num_pts-1);

% PHI
phi = (points - 1) * d_phi;

% x
x = 1 - cos(deg2rad(phi));

% ytx
ytx = 5 * thickness * (0.2969 * (sqrt(x)) - (0.126 * x) - (0.3516 * (x.^2)) + (0.2843 * (x.^3))+(whatisthis *(x.^4)));

% ycx
ycx = max_camber.*(((2 .* max_camber_pos - x) .* x)/(max_camber_pos^2));

% yc'x
ycx_p = ((2 * max_camber) / max_camber_pos) * (1 - ytx / max_camber_pos);

% theta
theta = rad2deg(atan(ycx_p));

% x upper edge
x_upper = x - (ytx .* sin(deg2rad(theta)));

% y upper edge
y_upper = ycx + (ytx .* cos(deg2rad(x_upper)));

% x lower edge
x_lower = x + (ytx .* sin(deg2rad(theta)));

% y lower edge
y_lower = ycx - (ytx .* cos(deg2rad(theta)));

% scaled coords
x_upper_scaled = x_upper * chord;
y_upper_scaled = y_upper * chord;
x_lower_scaled = x_lower * chord;
y_lower_scaled = y_lower * chord;

x_upper_scaled_2 = reshape(x_upper_scaled, [], 1);
y_upper_scaled_2 = reshape(y_upper_scaled, [], 1);
x_lower_scaled_2 = reshape(x_lower_scaled, [], 1);
y_lower_scaled_2 = reshape(y_lower_scaled, [], 1);


% print relevant parameters
fprintf( "max camber = %.4f\n", max_camber);
fprintf("position of max camber = %.4f\n", max_camber_pos);
fprintf("thickness = %.4f\n", thickness);
fprintf("delta phi = %.4f\n", d_phi);

%% plot 

figure(1);
hold on;
plot(x_upper_scaled_2, y_upper_scaled_2, "black");
plot(x_lower_scaled_2, y_lower_scaled_2, "black");
axis equal;
grid on;

figure(2);
hold on;
scatter(x_upper_scaled_2, y_upper_scaled_2, "filled", "black");
scatter(x_lower_scaled_2, y_lower_scaled_2, "filled", "black");
axis equal;
grid on;

%% dat export

upper_exp = [x_upper_scaled_2, y_upper_scaled_2];
lower_exp = [x_lower_scaled_2, y_upper_scaled_2];

% Sort upper_exp by column 1 in descending order
upper_exp_sorted = sortrows(upper_exp, 1, 'descend');

final_export = [upper_exp_sorted; lower_exp];


%dlmwrite('naca_dig.txt', final_export);

%% uncomment the following to export dat file
% NOTE - change name of .txt file before exporting each file

%writematrix(final_export, 'airfoil.txt', 'Delimiter', '\t');