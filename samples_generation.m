%1st matlab program in Signal Processing Techniques And Its Applications
%question-write a program to generate a signal of 4000 samples at frequency 2khz with
%sampling frequency 3khz.
%converting analog to digital also before i used samples instead of k i got only one constant value instead of all values.i need to use loop variable k
clear all;
close all;
clc;
% Define signal and sampling parameters
F=2000; %hz;
A=1; %amplitude
phi=0;
Fs = 5000; %sampling frequency
samples = 4000; %total number of samples
% Preallocate arrays for time and signal values
x=zeros(1,samples);
t=zeros(1,samples);
% Generate each sample using the discrete-time sine formula
for k=1:samples
    t(k)=(k-1)/Fs; 
    x(k) = A*sin(2*pi*F*t(k));
end
disp(x) %to display amplitude levels
% Plot the first 200 samples for a readable view
plot(t(1:200), x(1:200)); %we can use limit to limit x and y axis
xlabel('time(secs)');
ylabel('amplitude');
grid("on"); %to show grid