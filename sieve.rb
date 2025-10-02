class Sieve
  attr_reader :primes

  def initialize(number)
    @range = (2..number).to_a
    @primes = []
    run 
  end

  private

  def run 
    while(@primes << @range.shift && @range.any?)
      print "\n#{@primes.last}: "
      mark_multiples(@primes.last, @range.last)
    end
    @primes.compact!
    puts
  end

  def mark_multiples(number, max)
    multiplier = 2

    while(number * multipiler)<= max
      print " #{number * multipiler}"
      @range.delete(number * multiplier)
      multiplier += 1
    end
  end
end