Program TugasWheatstone;
Uses crt;
var r1, r2, r3, hasil_rx : real;

procedure validasi_input (var r: real; nama: string);
begin
repeat
write('Masukan ', nama, ' (Ohm): ');
readln(r);
if (r <= 0) Then
    writeln('Peringatan Nilai harus lebih dari )!');
until ( r > 0);
end;

function hitung_rx(r1, r2, r3: real): real;
begin hitung_rx := r2 * (r3 / r1);
end;
 procedure tampil_hasil (rx: real);
 begin
    writeln;
    writeln('Hasil Rx ketemu: ', rx:0:2, 'Ohm');
    writeln('================================');
 end;

 begin
    writeln('Hitung Hambatan Jembatan Wheatstone');
    writeln('====================================');

    validasi_input(r1, 'R1');
    validasi_input(r2, 'R2');
    validasi_input(r3, 'R3');

    hasil_rx := hitung_rx(r1, r2, r3);
    tampil_hasil(hasil_rx);
    readln;
end.