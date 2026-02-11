=begin
================================================================================
                         COMPLETE RUBY LANGUAGE COURSE
                     BASIC → INTERMEDIATE → ADVANCED
                 (Learn by reading COMMENTS + CODE)

 HOW TO RUN:
 - Install Ruby
 - Run: ruby ruby_full_course.rb
================================================================================
=end

# =============================================================================
# 1️⃣ BASIC OUTPUT
# =============================================================================
puts "========= RUBY FULL COURSE START =========\n"

# =============================================================================
# 2️⃣ VARIABLES & DATA TYPES
# =============================================================================

# Ruby is dynamically typed
name = "Bhanu"          # String
age = 20                # Integer
marks = 88.75           # Float
grade = 'A'             # Character (String of length 1)
is_student = true       # Boolean

puts "Name: #{name}"
puts "Age: #{age}"
puts "Marks: #{marks}"
puts "Grade: #{grade}"
puts "Is Student: #{is_student}"

# =============================================================================
# 3️⃣ TYPE CHECKING
# =============================================================================
puts "\nTypes:"
puts name.class
puts age.class
puts marks.class
puts is_student.class

# =============================================================================
# 4️⃣ OPERATORS
# =============================================================================
a, b = 10, 3

puts "\nOperators:"
puts a + b     # addition
puts a - b     # subtraction
puts a * b     # multiplication
puts a / b     # division (integer division)
puts a % b     # modulus
puts a > b     # relational
puts a == b    # equality

# =============================================================================
# 5️⃣ CONDITIONAL STATEMENTS
# =============================================================================
puts "\nConditionals:"
if marks >= 90
  puts "Excellent"
elsif marks >= 60
  puts "Good"
else
  puts "Fail"
end

# Case statement
case grade
when 'A'
  puts "Top Grade"
when 'B'
  puts "Average"
else
  puts "Needs Improvement"
end

# =============================================================================
# 6️⃣ LOOPS
# =============================================================================
puts "\nFor Loop:"
for i in 1..5
  print "#{i} "
end

puts "\n\nWhile Loop:"
i = 1
while i <= 3
  puts i
  i += 1
end

puts "\nEach Loop:"
[1, 2, 3].each do |num|
  puts num
end

# =============================================================================
# 7️⃣ DATA STRUCTURES
# =============================================================================

# Array
numbers = [10, 20, 30, 40]
puts "\nArray: #{numbers}"

# Hash (Dictionary)
student = {
  name: "Bhanu",
  age: 20,
  marks: 88.75
}
puts "Hash: #{student}"

# Set (needs require)
require 'set'
unique_nums = Set.new([1, 2, 2, 3])
puts "Set: #{unique_nums.to_a}"

# =============================================================================
# 8️⃣ METHODS
# =============================================================================
def add(x, y)
  x + y
end

def greet(name = "User")
  puts "Hello #{name}"
end

puts "\nMethods:"
puts "Add: #{add(5, 10)}"
greet("Bhanu")

# =============================================================================
# 9️⃣ BLOCKS, PROCS & LAMBDAS
# =============================================================================
puts "\nBlocks:"
5.times { |n| puts n }

# Proc
my_proc = Proc.new { |x| x * 2 }
puts "Proc Result: #{my_proc.call(5)}"

# Lambda
my_lambda = ->(x) { x * 3 }
puts "Lambda Result: #{my_lambda.call(5)}"

# =============================================================================
# 🔟 OOP – CLASS & OBJECT
# =============================================================================
class Student
  attr_accessor :name, :age

  def initialize(name, age)
    @name = name
    @age = age
  end

  def display
    puts "Student: #{@name}, #{@age}"
  end
end

s1 = Student.new("Bhanu", 20)
s1.display

# =============================================================================
# 1️⃣1️⃣ INHERITANCE & POLYMORPHISM
# =============================================================================
class Person
  def initialize(name)
    @name = name
  end

  def display
    puts "Person: #{@name}"
  end
end

class CollegeStudent < Person
  def initialize(name, college)
    super(name)
    @college = college
  end

  def display
    puts "#{@name} studies at #{@college}"
  end
end

p = CollegeStudent.new("Bhanu", "GIOE")
p.display

# =============================================================================
# 1️⃣2️⃣ ENCAPSULATION
# =============================================================================
class BankAccount
  def initialize
    @balance = 0
  end

  def deposit(amount)
    @balance += amount
  end

  def balance
    @balance
  end
end

acc = BankAccount.new
acc.deposit(5000)
puts "\nBalance: #{acc.balance}"

# =============================================================================
# 1️⃣3️⃣ MODULES & MIXINS
# =============================================================================
module Payment
  def pay(amount)
    puts "Paid ₹#{amount}"
  end
end

class UPI
  include Payment
end

upi = UPI.new
upi.pay(1000)

# =============================================================================
# 1️⃣4️⃣ EXCEPTION HANDLING
# =============================================================================
puts "\nException Handling:"
begin
  x = 10 / 0
rescue => e
  puts "Error: #{e.message}"
ensure
  puts "Finally executed"
end

# =============================================================================
# 1️⃣5️⃣ FILE HANDLING
# =============================================================================
File.write("demo.txt", "Hello from Ruby file handling")

puts "\nFile Content:"
puts File.read("demo.txt")

# =============================================================================
# 1️⃣6️⃣ JSON HANDLING
# =============================================================================
require 'json'

data = { name: "Bhanu", age: 20 }
json_data = data.to_json

puts "\nJSON Encode:"
puts json_data

puts "JSON Decode:"
obj = JSON.parse(json_data)
puts obj["name"]

# =============================================================================
# 1️⃣7️⃣ THREADS
# =============================================================================
puts "\nThreads:"
t = Thread.new do
  sleep 1
  puts "Thread executed"
end
t.join

# =============================================================================
# 1️⃣8️⃣ ENUMERABLES & ADVANCED COLLECTIONS
# =============================================================================
puts "\nEnumerables:"
nums = [1, 2, 3, 4, 5]
puts nums.map { |x| x * 2 }
puts nums.select { |x| x.even? }

# =============================================================================
# END
# =============================================================================
puts "\n========= RUBY FULL COURSE END ========="
