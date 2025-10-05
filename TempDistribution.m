
clc % clear command window
clear % clear workspace

% Geometric Parameters
W = 1; % Width of the domain
H = 1 % Height of the domain
Nx = 101; % Number of grid points in x direction
Ny = 101 % Number of grid points in y direction
dx = W/(Nx-1); % (delta)x
dy = H/(Nx-1); % (delta)y

% Initial condition
T = zeros(Nx, Ny); % Create a Nx by Ny matrix with all the elements being 0

% Side temperatures;
TT = 100; % Top side temperature in Celcius
% Since 3 other sides are 0 degrees we don't need to specify them

% Assign the value of TT to all the grid points at the top (excluding corners)
T(2:Nx-1,Ny) = TT;

% Calculating temperatures of corner grid points at the top
T(1,1) = (TT + 0)/ 2; % Top left element
T(1,Ny) = (TT + 0)/ 2; % Top right element

% Caulculating the temperature distribution.
e_s = 0.001; % Define desired percent approximate error.
error = 10; % Define error variable
Iter = 0;

while (error > e_s) % Iterate until the desired error tolerance is achieved.

    Iter = Iter + 1;
    % Before going to the next iteration save the calculated value for error calculation
    T_old = T;

    for j = 2:Ny-1
        for i = 2:Nx-1
            % Algebraic equation calculated from Laplace
            T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4;
        end
    end
    error = max(max(abs((T - T_old) ./ (T_old + eps)))) * 100;
    fprintf('Error for iteration number %.0f is %.10f\n', Iter, error) 
end

% Write the results into an output file
writematrix(T, 'TempDist.txt', 'Delimiter', 'tab');

% Define a contour plot for visualization   
x = 0:dx:W;
y = 0:dy:H;
colormap(jet);
contourf(x, y, T');
colorbar; % Displays the colors and their correspounding temperatures
title('Temperature Distribution');
xlabel('x');
ylabel('y');

% Display the temperature at the center of the domain with 5 decimals
fprintf('Temperature at the center of the domain: %.5f degrees Celcius\n', T(51,51));

