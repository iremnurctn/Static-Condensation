clear all;clc;
syms K11 K12 K13 K21 K22 K23 K31 K32 K33
K11-[K21 K31]*inv([K22 K32;K32 K33])*[K21;K31]
% Compute simplified symbolic expression
simplifiedExpr = simplify(ans)