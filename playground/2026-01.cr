input = "input/2026-01.txt"
arr = File.read_lines(input).tally.to_a
sorted = arr.sort_by do |entry| entry[1] end
first = sorted.reverse[0...3].reduce(1) do |prod, el|
  prod * el[0].to_i32
end
second = sorted[0...3].reduce(1) do |prod, el|
  prod * el[0].to_i32
end
