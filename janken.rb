loop do
   
    puts "じゃんけん"
    puts "0 (グー) 、1(チョキ) 、2 (パー) 、3 (やめる)"
    my_hand = gets.chomp.to_i
    pc_hand = rand(3)
    hand_type = ["グー","チョキ","パー"]
    puts "ホイ！"
    puts "---------------------------------------"
    while my_hand == pc_hand
        puts"あなたは#{hand_type[my_hand]}です。"
        puts"あいては#{hand_type[pc_hand]}です。"
        puts "---------------------------------------"
        puts "あいこで！"
        my_hand = gets.chomp.to_i
        pc_hand = rand(3)
        hand_type = ["グー","チョキ","パー"]
        puts"しょ"
        puts "---------------------------------------"
             
    end

    if my_hand == 3
        break
    end
    if my_hand > 4
        puts "不当な数値です"      
        next
    end

    while (my_hand == 0 && pc_hand == 1) ||( my_hand == 1 && pc_hand == 2 )||(my_hand == 2 && pc_hand == 0)
        puts"あなたは#{hand_type[my_hand]}です。"
        puts"あいては#{hand_type[pc_hand]}です。"
        puts "---------------------------------------"
        puts "あっちむいて"
        puts "0(上)1(下)2(右)3(左)"
        my_finger = gets.chomp.to_i
        pc_finger = rand(4)
        vector = ["上","下","右","左"]
        puts "ホイ！"
        
        if my_finger>4
            puts "不当な数値です"
            puts "あっちむいて"
            puts "0(上)1(下)2(右)3(左)"
            my_finger = gets.chomp.to_i
            pc_finger = rand(4)
            vector = ["上","下","右","左"]
            puts "ホイ！"
            puts "---------------------------------------"
        end
        puts "あなた:#{vector[my_finger]}をだしました"
        puts "あいて:#{vector[pc_finger]}をだしました"
        break
    end
  
    while  (my_hand == 0 && pc_hand == 2 )||( my_hand == 1 && pc_hand == 0 )||(my_hand == 2 && pc_hand == 1)
        puts"あなたは#{hand_type[my_hand]}です。"
        puts"あいては#{hand_type[pc_hand]}です。"
        puts "---------------------------------------"
        puts "あっちむいて"
        puts "0(上)1(下)2(右)3(左)"
        my_loser = gets.chomp.to_i
        pc_finger = rand(4)
        vector = ["上","下","右","左"]
        puts "ホイ！"
        puts "---------------------------------------"
        
        if  my_loser>4
            puts "不当な数値です"
            puts "あっちむいて"
            puts "0(上)1(下)2(右)3(左)"
            my_loser = gets.chomp.to_i
            pc_finger = rand(4)
            vector = ["上","下","右","左"]
            puts "ホイ！"
            puts "---------------------------------------"

        end
        puts "あなた:#{vector[my_loser]}をだしました"
        puts "あいて:#{vector[pc_finger]}をだしました"
        break
    end

      if(my_finger != pc_finger) 
            next      
    elsif(my_loser!= pc_finger) 
             next
    end
#勝敗
    if my_finger == pc_finger #then
                puts "あなた:#{vector[my_finger]}をだしました"
                puts "あいて:#{vector[pc_finger]}をだしました"
                puts "あなたの勝ちです"
                break
    end

    if my_loser == pc_finger #then
                puts "あなた:#{vector[my_loser]}をだしました"
                puts "あいて:#{vector[pc_finger]}をだしました"
                puts "あなたの負けです"
                break
    end
end