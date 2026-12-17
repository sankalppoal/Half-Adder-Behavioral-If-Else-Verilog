module hab1tb;
reg a,b;
wire sum,carry;
hab1 uut(.a(a),.b(b),.sum(sum),.carry(carry));
initial begin
 #10;
 a=0;b=0; #10;
 a=0;b=1; #10;
 a=1;b=0; #10;
 a=1;b=1; #10;
 #10;
end
endmodule