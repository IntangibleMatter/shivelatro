SMODS.Atlas({
	key = "shivelatro_joker",
	path = "shivelatro_jokers.png",
	px = 71,
	py = 95,
})

SMODS.Joker({
	key = "j_tedd",
	loc_txt = {
		name = "Tedd",
		text = {
			"All played {C:attention}Kings{} and",
			"{C:attention}Jacks{} become {C:attention}Queens{}.",
		},
	},

	config = { extra = {} },

	rarity = 3,

	atlas = "shivelatro_joker",
	pos = { x = 0, y = 0 },

	cost = 6,

	loc_vars = function(self, info_queue, card)
		return {}
	end,

	calculate = function(self, card, context)
		if context.before then
			local to_transform = {}
			for k, v in ipairs(context.scoring_hand) do
				if v:is_face() then
					to_transform[#to_transform + 1] = v
					G.E_MANAGER:add_event(Event({
						func = function()
							v:juice_up()
							return true
						end,
					}))
					G.E_MANAGER:add_event(Event({
						func = function()
							local ncard = v
							local suit_prefix = string.sub(ncard.base.suit, 1, 1) .. "_"
							local rank_suffix = "Q"
							ncard:set_base(G.P_CARDS[suit_prefix .. rank_suffix])
							return true
						end,
					}))
				end
			end
		end
	end,
})
