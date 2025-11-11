def calc_k(l,w,h)
  b = []
  w.times do |x|
    (h-1).downto(0) do |y|
      b << l[y][x] 
    end
  end
  b.join.to_i(2)
end

lines = File.readlines("img", chomp:true)
puts "H: #{lines.size}"
puts "W: #{lines.first.size}"
puts "K: #{calc_k(lines, lines.first.size, lines.size)}"

