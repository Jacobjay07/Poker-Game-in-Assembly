.intel_syntax noprefix

.data
# String constants

	WelcomeMsg:	 .asciz "=== Welcome to Jelly Bean Blackjack! ==="
	StartMsg:	 .asciz "You start with 10 jelly beans. Try not to lose them all!"
	NewHandMsg:	 .asciz "--- New Hand ---"
	StashMsg:	 .asciz "Your jelly bean stash: "
	BetMsg:		 .asciz "How many jelly beans do you wager? "
	MinBetMsg:	 .asciz "Minimum bet is 1. Setting bet to 1."
	MaxBetMsg:	 .asciz "You can't bet more than you have! Setting bet to "
	Card1Msg:	 .asciz "Your first card: "
	Card2Msg:	 .asciz "Your second card: "
	YourTotal:	 .asciz "Your total: "
	DealerShows:	 .asciz "Dealer shows: "
	HitStandMsg:	 .asciz "Hit (1) or Stand (2)? "
	DrewMsg:	 .asciz "You drew: "
	BustMsg:	 .asciz "BUST! You went over 21!"
	RevealMsg:	 .asciz "Dealer's hidden card is revealed."
	DealerTotal:	 .asciz "Dealer's total: "
	DealerDraws:	 .asciz "Dealer draws: "
	DealerBust:	 .asciz "Dealer busts! You win!"
	DealerWins:	 .asciz "Dealer wins."
	YouWin:		 .asciz "You win!"
	PushMsg:	 .asciz "Push! It's a tie. Bet returned."
	BrokeMsg:	 .asciz "You're out of jelly beans! Game over."
	AgainMsg:	 .asciz "Play another hand? Yes (1) / No (2): "
	WalkMsg:	 .asciz "You walk away with "
	WalkEnd:	 .asciz " jelly beans. Thanks for playing!"
	NewLine:	 .asciz "\n"


# Game state variables
	player_total:	 .quad 0
	dealer_total:	 .quad 0
	player_card:	 .quad 0
	dealer_card:	 .quad 0
	bet:		 .quad 0
	stash:		 .quad 0
	choice:		 .quad 0


.text
.global Program


Program:
# Your code starts here

	lea rcx, WelcomeMsg
	call PrintStrZ

	lea rcx, NewLine
	call PrintStrZ

	lea rcx, StartMsg
	call PrintStrZ

	lea rcx, NewLine
	call PrintStrZ

	mov rcx, 10
	mov stash, rcx


GameLoop:

	lea rcx, NewLine
	call PrintStrZ

	lea rcx, NewHandMsg
	call PrintStrZ

	lea rcx, NewLine
	call PrintStrZ

	lea rcx, StashMsg
	call PrintStrZ

	mov rcx, stash
	call PrintInt64

	lea rcx, NewLine
	call PrintStrZ

GetBet:


	lea rcx, BetMsg
	call PrintStrZ

	call ScanInt64
	mov bet, rcx

#If statements

	mov rcx, bet
	cmp rcx, 1
	jl LessThanOne

	mov rcx, bet
	mov rdx, stash
	cmp rcx, rdx
	jg BiggerThanStash

	jmp DealInitialCards


LessThanOne:

		mov rcx, 1
		mov bet, rcx

		lea rcx, MinBetMsg
		call PrintStrZ

		lea rcx, NewLine
		call PrintStrZ

		jmp DealInitialCards


BiggerThanStash:

		mov rcx, stash
		mov bet, rcx

		lea rcx, MaxBetMsg
		call PrintStrZ

		mov rcx, bet
		call PrintInt64

		lea rcx, NewLine
		call PrintStrZ

		jmp DealInitialCards


DealInitialCards:

#Deal Player Card 1


			mov rcx, 10
			call GetRandom
			add rcx, 1
			mov player_card, rcx
			mov player_total, rcx

			lea rcx, Card1Msg
			call PrintStrZ

			mov rcx, player_card
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

#Deal Player Card 2

			mov rcx, 10
			call GetRandom
			add rcx, 1

			mov rcx, player_total
			add rcx, player_card
			mov player_total, rcx

			lea rcx, Card2Msg
			call PrintStrZ

			mov rcx, player_card
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

			lea rcx, YourTotal
			call PrintStrZ

			mov rcx, player_total
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

#Deal dealer card 1

			mov rcx, 10
			call GetRandom
			add rcx, 1
			mov dealer_card, rcx
			mov dealer_total, rcx

			lea rcx, DealerShows
			call PrintStrZ

			mov rcx, dealer_card
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

#Deal dealer card 2 (Hidden)

			mov rcx, 10
			call GetRandom
			add rcx, 1
			mov dealer_card, rcx

			mov rcx, dealer_total
			add rcx, dealer_card
			mov dealer_total, rcx

#Player's turn: Hit or Stand

Do:

			lea rcx, NewLine
			call PrintStrZ

			lea rcx, HitStandMsg
			call PrintStrZ

			call ScanInt64
			mov choice, rcx

			mov rcx, choice

			cmp rcx, 1
			je Option1

			jmp DealerTurn

Option1:

			mov rcx, 10
			call GetRandom
			add rcx, 1
			mov player_card, rcx

			mov rcx, player_total
			add rcx, player_card
			mov player_total, rcx

			lea rcx, DrewMsg
			call PrintStrZ

			mov rcx, player_card
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

			lea rcx, YourTotal
			call PrintStrZ

			mov rcx, player_total
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ


			mov rcx, player_total
			cmp rcx, 21
			jg TooMuch

			jmp Do

TooMuch:

			lea rcx, BustMsg
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			jmp PlayerBusted


DealerTurn:

			mov rcx, player_total
			cmp rcx, 21
			jg PlayerBusted

Under21:

			lea rcx, NewLine
			call PrintStrZ

			lea rcx, RevealMsg
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			lea rcx, DealerTotal
			call PrintStrZ

			mov rcx, dealer_total
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ


DealerHitLoop:

			mov rcx, dealer_total
			cmp rcx, 17
			jge DetermineWinner

Under17:

			mov rcx, 10
			call GetRandom
			add rcx, 1
			mov dealer_card, rcx

			mov rcx, dealer_total
			add rcx, dealer_card
			mov dealer_total, rcx

			lea rcx, DealerDraws
			call PrintStrZ

			mov rcx, dealer_card
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ


			lea rcx, DealerTotal
			call PrintStrZ

			mov rcx, dealer_total
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

			jmp DealerHitLoop

#Determine Winner

DetermineWinner:

			mov rcx, dealer_total
			cmp rcx, 21
			jg DealerBusted


			mov rcx, dealer_total
			mov rdx, player_total
			cmp rcx, rdx
			jg DealerWin


			mov rcx, player_total
			mov rdx, dealer_total
			cmp rcx, rdx
			jg PlayerWin


			lea rcx, PushMsg
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			jmp AfterHand


DealerBusted:

			lea rcx, DealerBust
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ


			mov rcx, stash
			add rcx, bet
			mov stash, rcx

			jmp AfterHand

DealerWin:

			lea rcx, DealerWins
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			mov rcx, stash
			sub rcx, bet
			mov stash, rcx

			jmp AfterHand

PlayerWin:
			lea rcx, YouWin
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			mov rcx, stash
			add rcx, bet
			mov stash, rcx

			jmp AfterHand

PlayerBusted:
			mov rcx, stash
			sub rcx, bet
			mov stash, rcx

			jmp AfterHand

AfterHand:
			lea rcx, StashMsg
			call PrintStrZ

			mov rcx, stash
			call PrintInt64

			lea rcx, NewLine
			call PrintStrZ

			mov rcx, stash
			cmp rcx, 0
			jle Broke


			lea rcx, AgainMsg
			call PrintStrZ

			call ScanInt64
			mov choice, rcx

			mov rcx, choice
			cmp rcx, 1
			je GameLoop

			jmp WalkAway

Broke:
			lea rcx, BrokeMsg
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ

			jmp ProgramEnd

WalkAway:
			lea rcx, NewLine
			call PrintStrZ

			lea rcx, WalkMsg
			call PrintStrZ

			mov rcx, stash
			call PrintInt64


			lea rcx, WalkEnd
			call PrintStrZ

			lea rcx, NewLine
			call PrintStrZ



			call ProgramEnd

