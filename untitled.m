disp('Welocme to the ultimate matrix solver');
options = {'rref','ref','algebric','transpose','trace','inverse'};

choice = input('enter your solution type: ','s' )
X = string(choice);
while ~ismember(X, options)
    choice = input('enter your solution type: ','s')
    X = string(choice);
end

switch choice
    case 'reff' 
        Matrix = input("enter your matrix ");        
        A = Matrix;
[R,C] = size(A);
X = 1; %column counter
Y = 1; % ROw counter
while C >= X && R >= Y
 pivot_value = A(Y,X);

    if pivot_value == 0
        %cheking if the pivot value equal to 0 if yes swap with a nonzero row 
        swapped = false; 
        for r = Y+1:R
            if A(r,X) ~= 0
                temp = A(r,:);
                A(r,:) = A(Y,:);
                A(Y,:) = temp;
                pivot_value = A(Y,X);
                swapped = true;
                break
            end
         end
        if ~swapped
            X=X+1;
            continue;
        end
    end
    if pivot_value ~= 0
       A(Y,:) = A(Y,:) / pivot_value;
    end
    for r = 1:R
        if r ~= Y
            factor = A(r,X);
            A(r,:) = A(r,:) - factor * A(Y,:);

        end
    end
Y = Y+1;
X = X+1; 
end

disp(A); disp('type shit');

    case 'ref'
        Matrix = input("enter your matrix ");        
        A = input(Matrix);
[R,C] = size(A);
X = 1; %column counter
Y = 1; % ROw counter
while C >= X && R >= Y
 pivot_value = A(Y,X);

    if pivot_value == 0
        %cheking if the pivot value equal to 0 if yes swap with a nonzero row 
        swapped = false; 
        for r = Y+1:R
            if A(r,X) ~= 0
                temp = A(r,:);
                A(r,:) = A(Y,:);
                A(Y,:) = temp;
                pivot_value = A(Y,X);
                swapped = true;
                break
            end
         end
        if ~swapped
            X=X+1;
            continue;
        end
    end
    if pivot_value ~= 0
       A(Y,:) = A(Y,:) / pivot_value;
    end
    for r = Y:R
        if r ~= Y
            factor = A(r,X);
            A(r,:) = A(r,:) - factor * A(Y,:);

        end
    end
Y = Y+1;
X = X+1; 
end
disp(A);
    case 'algebric'
        ops = {'+','-','x'};
        disp("+ , - , x");
        arithmetic = input("your arithmetic op ",'s');
       while ~ismember(arithmetic,ops)
           disp("your choice isn't valid please chose of the following ")
             disp("+ , - , x");
        arithmetic = input("your arithmetic op ",'s');
       end
        

switch arithmetic
    case '+'
        Matrix1 = input("enter your matrix1 ");        
        A = Matrix1;                
        Matrix2 = input("enter your matrix2 ");        
        B = Matrix2;
[R,C] = size(A);
[R1,C1] = size(B);

X = 1; %column counter
Y = 1; % ROw counter
if R == R1 && C == C1
    N = zeros(R1,C1);
while C >= Y && R >= X

       for c = 1:C
            N(X,c) = A(X,c) + B(X,c);
       end
Y = Y+1;
X = X+1;
   
    
end     
else
disp('matrixes must have the same size');
end
disp(N);
    case '-'
        Matrix1 = input("enter your matrix1 ");        
        A = Matrix1;                
        Matrix2 = input("enter your matrix2 ");        
        B = Matrix2;        
[R,C] = size(A);
[R1,C1] = size(B);

X = 1; %column counter
Y = 1; % ROw counter
if R == R1 && C == C1
    N = zeros(R1,C1);
while C >= X && R >= Y

       for c = 1:C
            N(X,c) = A(X,c) - B(X,c);
       end
Y = Y+1;
X = X+1;
   
    
end     
else
disp('matrixes must have the same size');
end
disp(N);

    case 'x'
        Matrix1 = input("enter your Matrix ");        
        A = Matrix1;                
        multiplier = input("enter your multiplier ");        
        B = multiplier;
        [R,C] = size(A);
        [R1,C1] = size(B);
        if isequal(size(B),[1,1])
            [R,C] = size(A);
X = 1; %column counter
    N = zeros(R,C);
while R >= X

       for c = 1:C
            N(X,c) = B * A(X,c);
       end
X = X+1;
        

end
disp(N)
        elseif isequal(C,R1)


X = 1; %column counter
Y = 1; % ROw counter
    N = zeros(R,C1);
while Y <= R
        
        for cols = 1:C1
            F2 = 0;
       for c = 1:C
            F1 = A(Y,c) * B(c,cols);
            F2 = F1 + F2;
       end
       N(Y,cols) = F2;
        end
        Y = Y+1;
        
   
end                
disp(N);

        else 
            disp("your matrixes must satisfy mxn * nxz")

        end
        
end
    case 'transpose'
        Matrix1 = input("enter your Matrix ");        
        A = Matrix1; 
        [R,C] = size(A);
        N = zeros(C,R);
        
            for r = 1:R
                for c = 1:C
                    temp = A(r,c);
                    N(c,r) = temp;
                end
            end
        disp(N)

    case'trace'
        Matrix1 = input("enter your square Matrix ");        
        A = Matrix1; 
        [R,C] = size(A);
        F2 = 0;
        if isequal(R,C)
            for c = 1:C
              F1 = A(c,c);
              F2 = F1 + F2;
            end
        fprintf("the trace of the matrix is %f\n ",F2);
            
        else
            Disp("the matrix must be a square matrix MxM");
            
        end
    case'inverse'
        Matrix1 = input("enter your square Matrix ");        
        A = Matrix1; 
        [R,C] = size(A);
        I = zeros(R,C);
                F2 = 0;
                F3 = 0;
        if isequal(R,C)
            for c = 1:C
              I(c,c) = 1;
            end
            N = [A,I];
X = 1; %column counter
Y = 1; % ROw counter
while 2*C >= X && R >= Y
 pivot_value = N(Y,X);

    if pivot_value == 0
        %cheking if the pivot value equal to 0 if yes swap with a nonzero row 
        swapped = false; 
        for r = Y+1:R
            if N(r,X) ~= 0
                temp = N(r,:);
                N(r,:) = N(Y,:);
                N(Y,:) = temp;
                pivot_value = N(Y,X);
                swapped = true;
                break
            end
         end
        if ~swapped
            X=X+1;
            continue;
        end
    end
    if pivot_value ~= 0
       N(Y,:) = N(Y,:) / pivot_value;
    end
    for r = 1:R
        if r ~= Y
            factor = N(r,X);
            N(r,:) = N(r,:) - factor * N(Y,:);

        end
    end
Y = Y+1;
X = X+1; 
end
            for c = 1:C
              F1 = N(c,c);
              F2 = F1 + F2;
            end
            for c = 1:C
              F1 = I(c,c);
              F3 = F1 + F3;
            end
            if isequal(F3,F2)
                D = zeros(R,C);
            for verse = 1:R
                for esrev = 1:C
                    D(verse,esrev) = N(verse,esrev+C);
                end
            end
            fprintf('the inverse is');
            disp(D);
            
            else
                disp('the matrix is singular');
            end
            
        else
            Disp("the matrix must be a square matrix MxM");
        end

      
    
end

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":38}
%---
