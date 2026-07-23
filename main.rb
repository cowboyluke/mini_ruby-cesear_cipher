reply = 0 #declared here for global scope

#method declarations

def startProgram
    loop do   
        print "Hello welcome to the simple ceasar cipher would you like to\n 1) Encode\n 2) decode\n(Please type either \"1\" or \"2\"): "
        reply = gets.chomp
        if (reply.to_i == 1) #I had it as "1" which is an obvious bug now that i see it 
            encode
            break
        elsif (reply.to_i == 2)
            decode
            break
        end
    end
    go_again?
end

def encode
print "Type the message you would like to encode: "
reply = gets.chomp
print "Your encoded message is: " + encode_msg(reply) + "\n"
end

def decode
print "Type the message you would like to decode: "
reply = gets.chomp
print "Your decoded message is: " + decode_msg(reply) + "\n"
end

def encode_msg(msg) #needs to return string
    arr = msg.split("").map do |char|
        temp = char.ord
        if (temp == 90)
            temp = 65
        elsif (temp == 122)
            temp = 97
        elsif (temp == 127)
            temp = 0
        elsif (temp > 127)
            return "Please use only the 128 members of the ASCII code."
        else
            temp += 1
        end
    end
    arr2 = arr.map do |char|
        char = char.chr
    end
    arr2.join
end

def decode_msg(msg) #needs to return string
    arr = msg.split("").map do |chr|
            temp = chr.ord
            if (temp == 65)
                temp = 90
            elsif (temp == 97)
                temp = 122
            elsif (temp == 0) #this may create some problems *************************************
                temp = 127
            elsif (temp > 127)
                return "Please use only the 128 members of the ASCII code."
            else
                temp -= 1
            end
    end
    arr2 = arr.map do |char|
        char = char.chr
    end
    arr2.join
end

def go_again?
    loop do
        print "Would you like to encode or decode another message? (Type \"Y\" or \"N\"): "
        reply = gets.chomp
        if (reply.upcase == "Y")
            startProgram
            break
        elsif (reply.upcase == "N")
            print "Ok, Goodbye :)\n"
            break
        end
    end
end #if you have a blank line after this it doesnt like it...

#method calls
startProgram