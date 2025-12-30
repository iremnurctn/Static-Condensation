clear all;clc;
% Wilson, E. L. (1974). The static condensation algorithm. International Journal for Numerical Methods in Engineering, 8(1), 198-203.
% Static Condensation PDF
% STATIC CONDENSATION
%%%%%%%%%%%% TEST CASES %%%%%%%%%%%%%%%%%%%%
% NE : The number of degrees of freedom to be eliminated 
% Warning: In the original stiffness matrix and force vector, the unknowns to be eliminated are are stored last
%%%%%%%%%%%% Test Case 1 %%%%%%%%%%%%%%%%%%
K=[10 4 5;4 9 3;5 3 8];
F=[10; 20; 30]; 
NE=1;
[Kcondensed,Fcondensed] = StaticCondensation(K,F,NE);
disp('--- Results for Test Case 1 ---');
fprintf('Kcondensed =\n');
disp(Kcondensed);
fprintf('Fcondensed =\n');
disp(Fcondensed);
%%%%%%%%%%%% Test Case 2 %%%%%%%%%%%%%%%%%
K=[10 4 5;4 9 3;5 3 8];
F=[10; 20; 30]; 
NE=2;
[Kcondensed,Fcondensed] = StaticCondensation(K,F,NE);
disp('--- Results for Test Case 2 ---');
fprintf('Kcondensed =\n');
disp(Kcondensed);
fprintf('Fcondensed =\n');
disp(Fcondensed);
%%%%%%%%%%%% Test Case 3 %%%%%%%%%%%%%%%%%
K=[10 2 1 1;2 9 2 1;1 2 8 2;1 1 2 7];
F =[10; 20; 30; 40];
NE=2;
[Kcondensed,Fcondensed] = StaticCondensation(K,F,NE);
disp('--- Results for Test Case 3 ---');
fprintf('Kcondensed =\n');
disp(Kcondensed);
fprintf('Fcondensed =\n');
disp(Fcondensed);
%%%%%%%%%%%%%%%%% StaticCondensation Function %%%%%%%%%%%%%%%
function [Kcondensed,Fcondensed] = StaticCondensation(K,F,NE)
% The size of original matrix 
ND = size(K,1); 
% The size of the reduced matrix
NR = ND - NE; 
% The reduced matrices initilaziton
Kcondensed = zeros(NR,NR); 
Fcondensed = zeros(NR,1); 
for M = 1:NE
    MAX = ND - M;
    N = MAX + 1;
    for J = 1:MAX
        F(J,1) = F(J,1) - K(J,N) * F(N,1) / K(N,N);
        for I = 1:J
            K(I,J) = K(I,J) - K(I,N) * K(N,J) / K(N,N);
            K(J,I) = K(I,J);   
        end
    end
end
for I = 1:NR
    Fcondensed(I) = F(I);
    for J = 1:NR
        Kcondensed(I,J) = K(I,J);
    end
end
end