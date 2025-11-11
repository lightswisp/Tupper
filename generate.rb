W=49;H=7;K=553279802829115920546213964494677958062357481638735598223088904685407812586422607514502245652643840
DW=500;S=DW/W
def f(k,w,h,x,y)
  (((k/(2**(h*(w-x-1)))%(2**h))/(2**(h-(1+y))))%2).to_i 
end

def gen_plot(w,h,s)
  buffer = []
  (h*s).times do |y|
    buffer[y]=[]
    (w*s).times do |x|
      buffer[y][x]=0
    end
  end
  return buffer
end

buffer     = gen_plot(W,H,S)
ppm_buffer = []

0.upto(H-1) do |i|
  0.upto(W-1) do |j|
    x = j
    y = H-i-1
    r = f(K,W,H,x,y)
    ((x*S)...((x*S)+S)).each do |xi|
      ((i*S)...((i*S)+S)).each do |yi|
       buffer[yi][xi]=r 
      end
    end
  end
end

ppm_buffer << "P1"
ppm_buffer << "#{W*S} #{H*S}"
ppm_buffer += buffer.map{|l|
  l.join(" ")+"\n"
}

o = File.open("out.ppm", "w")
ppm_buffer.each do |line|
  o.puts(line)
end
o.close

require "rmagick"
img = Magick::Image.read("out.ppm").first
img.write("out.jpg")
File.delete("out.ppm")
