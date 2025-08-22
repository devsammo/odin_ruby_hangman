require "yaml"

class HangmanGame
  attr_accessor :hangman_word, :hangman_word_array, :guess_array, :guesses_remaining, :letters_guessed

  def initialize
    @hangman_word = ""
    @hangman_word_array = []
    @guess_array = []
    @guesses_remaining = 8
    @letters_guessed = []
    self.play_game
  end

  def play_game
    self.print_game_welcome
    self.get_hangman_word
    self.print_guesses_remaining
    self.create_guess_array
    while self.guesses_remaining > 0
      self.get_user_guess
    end
  end

  def check_user_guess(user_guess)
    self.add_guessed_letter user_guess    
    if hangman_word_array.include?(user_guess)
      hangman_word_array.each_with_index do |letter, index|
        if letter == user_guess
          guess_array[index] = user_guess
          if hangman_word_array == guess_array
            puts "You won!"
            exit
          end
        end
      end
    else
      puts "Your guess is incorrect.\n\n"
      if guesses_remaining > 0
        puts "Guess again"
      elsif guesses_remaining == 0
        puts "Game over!"
        exit
      end
    end
    
    print_letters_guessed
    print_guess_array
  end

  def add_guessed_letter(letter)
    if not letters_guessed.include?(letter)
      letters_guessed << letter
    end
  end

  def get_user_guess
    puts "Enter a letter:"
    user_guess = gets.chomp.downcase
    self.guesses_remaining -= 1
    self.check_user_guess user_guess
  end

  def get_hangman_word
    f = File.readlines('google-10000-english-no-swears.txt').sample
    unless f.length > 5
      f = File.readlines('google-10000-english-no-swears.txt').sample
    end
    @hangman_word = f.chomp
    @hangman_word_array = hangman_word.split("")
    #puts "hangman word array: #{hangman_word_array}"
  end

  def create_guess_array
    @hangman_word.length.times do
      guess_array << "_"
    end
  end

  def print_letters_guessed
    puts "Letters you have guessed: #{letters_guessed}"
  end

  def print_guess_array
    puts "Your correct guesses so far: #{guess_array}"
  end

  def print_guesses_remaining
    puts "#{guesses_remaining} guesses remaining."
  end

  def print_game_welcome
    puts "In Hangman you must guess which letters are in a secret word.\nGuess one letter at a time until you complete the word or until you run out of guesses!\n\n"
  end
end

game = HangmanGame.new