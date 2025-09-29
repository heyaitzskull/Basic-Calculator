
class Calculator

  def addition(num1, num2)
    num1 + num2
  end

  def subtraction(num1, num2)
    num1 - num2
  end

  def multiplication(num1, num2)
    num1 * num2
  end

  def division(num1, num2)
    if num2 == 0
      return "Cannot divide by 0"
    end

    num1.fdiv(num2)
  end

  def int_division(num1, num2)
    if num2 == 0
      return "Cannot divide by 0"
    end

    num1.div(num2)
  end

  #goes through user input and calls the right method
  def calculate(expression)
    expr = expression.strip

    if expr.include?("//")

      if expr.scan("/").length > 2
        return "Invalid expression, please try again"
      end

      operator = "//"
      index = expr.index("//")

    else

      #checking if operations are entered more than once. ex: 3++3
      if expr.scan(/[\+\-\*\/]/).length > 1
        return "Invalid expression, please try again"
      end

      index = expr.index(/[\+\-\*\/]/)

      if index == nil
        return "Invalid expression, please try again"
      end

      operator = expr[index]
    end

    #getting the first and second number
    num1_str = expr[0...index]
    num2_str = expr[(index + operator.size)..-1]

    #ensure they are integers. Cannot type abc+10
    if num1_str !~ /^\d+$/ || num2_str !~ /^\d+$/
      return "Invalid expression, please try again"
    end

    #converting integers
    num1 = num1_str.to_i
    num2 = num2_str.to_i

    case operator
    when "+"
      addition(num1, num2)
    when "-"
      subtraction(num1, num2)
    when "*"
      multiplication(num1, num2)
    when "/"
      division(num1, num2)
    when "//"
      int_division(num1, num2)
    else
      "Invalid operator"
    end
  end
  end

puts "Hello, welcome to simple calculator!"
loop do

  puts "Please enter your arithmetic expression(or x if you want to exit): "
  expression = gets.chomp

  if expression.downcase.strip == "x"
    puts "Thank you for using simple calculator. Bye."
    break
  end

  calc = Calculator.new
  result = calc.calculate(expression)

  if result.is_a?(Numeric)
    puts "Result: #{result.round(2)}"
  else
    puts result   #already an error message string
  end

end