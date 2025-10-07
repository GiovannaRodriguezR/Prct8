%% 1. Polos deseados y matriz de salida para el integrador

% Polos deseados (5x1)
p_deseados = [-2.8 + 2.8566i; -2.8 - 2.8566i; -30; -40; -100];

% C_integral: salida a seguir = ángulo del motor (primer estado)
C_integral = [1, 0, 0, 0];

%% 2. Sistema aumentado para LQI

% Matriz A aumentada (5x5)
A_aug = [A, zeros(4,1);
        -C_integral, 0];

% Matriz B aumentada (5x1)
B_aug = [B;
         0];

%% 3. Ganancia aumentada usando 'place'

K_aug = place(A_aug, B_aug, p_deseados);

%% 4. Separación de ganancias

% Realimentación de estados (K*x)
Kx = K_aug(1:4);

% Acción integral (Ki * xi)
Ki = K_aug(5);

%% 5. Resultados

fprintf('=============================================\n');
fprintf('CONTROLADOR LQI - GANANCIAS OBTENIDAS:\n');
fprintf('=============================================\n');
fprintf('Kx (realimentación de estados):\n');
disp(Kx);
fprintf('Ki (acción integral):\n');
disp(Ki);
fprintf('\nLey de control para Simulink:\n');
fprintf('u = -Kx * x - Ki * ∫(Referencia - theta)\n\n');

% Visualización opcional
disp(K_aug);
disp(rp_sys);