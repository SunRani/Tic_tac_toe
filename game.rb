class Tic_tac_toe
  def play
    # Create and show board.
    game_board = create_board
    current_player = 1
    # Game loops
    current_player = player_turn(game_board, current_player) until check_winner(game_board, current_player)
  end

  def create_board
    ['_', '_', '_', '_', '_', '_', '_', '_', '_'] # rubocop:disable Style/WordArray
    # %w[_ _ _ _ _ _ _ _ _]
  end

  def show_board(board)
    puts "#{board[0]} #{board[1]} #{board[2]}\n#{board[3]} #{board[4]} #{board[5]}\n#{board[6]} #{board[7]} #{board[8]}"
  end

  def check_fullboard(board)
    return true if board.include?('_')

    false
  end

  def player_turn(board, player)
    puts 'Where would you like to place your piece?'
    choice = gets.chomp.to_i
    if board[choice - 1] != '_'
      while board[choice - 1] != '_'
        puts 'Please choice another space!'
        choice = gets.chomp.to_i
      end
    end
    if player == 1
      board[choice - 1] = 'X'
      player += 1
    elsif player == 2
      board[choice - 1] = 'O'
      player -= 1
    end
  end

  def check_winner(board, player)
    show_board(board)
    if board[0] == board[1] && board[1] == board[2] && board[0] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[3] == board[4] && board[4] == board[5] && board[3] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[6] == board[7] && board[7] == board[8] && board[6] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[0] == board[3] && board[3] == board[6] && board[0] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[1] == board[4] && board[4] == board[7] && board[1] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[2] == board[5] && board[5] == board[8] && board[2] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[0] == board[4] && board[4] == board[8] && board[0] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif board[2] == board[4] && board[4] == board[6] && board[2] != '_'
      puts "Congratulations, Player #{player}"
      true
    elsif !check_fullboard(board)
      puts "It's a tie!"
      true
    else
      false
    end
  end
end

tic_tac_tow = Tic_tac_toe.new
tic_tac_tow.play
