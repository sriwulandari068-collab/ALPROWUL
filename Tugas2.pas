Program TugasDayaSepeda;
Uses crt, math;

Var m, sdt, v, g, p :  real;

function turun (m, g, sdt: real): real;
begin turun := m * g * sin (sdt * pi / 180);
end;

function naik (m, g, sdt: real): real;
var f_gesek: real;
begin f_gesek := turun (m, g, sdt);
      naik := f_gesek + (m * g * sin(sdt * pi / 180 ));
end;

function daya(fp, v: real): real;
begin 
      daya := fp * v;
end;

begin
writeln('Analisis Daya Output Pesepeda');
writeln('=============================');

write('Massa total (kg): '); readln(m);
write('Sudut (derajat): '); readln(sdt);
write('Kecepatan (m/s): '); readln(v);

g := 9.8;
writeln('Hasil Perhitungan:');
writeln('Daya Output: ', daya(naik(m, g, sdt) ,v):0:2, ' Watt');
readln;
end.