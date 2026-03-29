require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

# メニュー表示
puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

loop do
  memo_type = gets.to_i # メニューの変数

    # １が押された時
  if memo_type == 1
    puts "拡張子を除いたファイル名を入力してください"
    fail_name = gets.chomp  # ファイル名の変数

    puts "メモしたい内容を記入してください"
    puts "完了したらCtrl + Dをおします"
    puts "※ WindowsはCtrl + Z ⇒ dir ⇒ Enter"

    memo_contents = []
    while text = gets
      memo_contents << text.chomp # メモにテキストを追加
    end
    # Ctrl+Dを押したらcsvに出力するようにする
    CSV.open("#{fail_name}.csv","w") do |csv|
      memo_contents.each do |text|
        csv << [text]
      end
    end

    break

    # ２が押された時
  elsif memo_type == 2
    puts "編集したいファイル名(拡張子除く)を入力してください"
    
    fail_name = gets.chomp

    puts "----------前回のメモ----------"
    # 開いたファイルの内容を表示する
    data = CSV.read("#{fail_name}.csv")
    data.each do |text|
      puts text[0]
    end
    puts "------------------------------"

    # メモを編集して上書きする
    puts "メモしたい内容を記入してください"
    puts "完了したらCtrl + Dをおします"
    puts "※ WindowsはCtrl + Z ⇒ dir ⇒ Enter"
    puts "------------------------------"
    
    memo_contents = []
    while text = gets
      memo_contents << text.chomp 
    end

    # Ctrl+Dを押したら既存のcsvに上書き保存されるようにする
    CSV.open("#{fail_name}.csv","w") do |csv|
      memo_contents.each do |text|
        csv << [text]
      end
    end

    break

  # １と２以外が押された時
  else 
    puts "１か２を選択してください"
  end
end