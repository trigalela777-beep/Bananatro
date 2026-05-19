--- STEAMODDED HEADER
--- MOD_NAME: Bananatro
--- MOD_ID: BANANAJOKER
--- MOD_AUTHOR: [thiagolela7]
--- MOD_DESCRIPTION: uninstall balatro now...
--- PREFIX: bnnt
--------------------------------------------
---------------MOD CODE --------------------

-- Activar optional features necesarios para DoublePrint
SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true,
    }
end

-- Guardar la ruta del mod durante la carga (SMODS.current_mod es nil en runtime)
local BNNT_MOD_PATH = SMODS.current_mod.path

-- Sobreescribir "Saved by Mr. Bones" por "Saved by ECQSPMAP!" cuando Pomni actua
local orig_localize = localize
function localize(...)
    local result = orig_localize(...)
    -- Si el juego pide la string de Mr. Bones y Pomni esta en el deck, reemplazarla
    if type(result) == 'string' and result:find("Mr%. Bones") then
        if G and G.jokers then
            for _, jcard in ipairs(G.jokers.cards) do
                if jcard.config and jcard.config.center and jcard.config.center.key == 'j_bnnt_pomni' then
                    return result:gsub("Mr%. Bones", "ECQSPMAP")
                end
            end
        end
    end
    return result
end

-- ============================================
-- LISTA GLOBAL DE JOKERS DEL MOD
-- ============================================

local MOD_JOKERS = { 'j_bnnt_peashooter', 'j_bnnt_notaxes', 'j_bnnt_sunflower', 'j_bnnt_rinonera', 'j_bnnt_particle', 'j_bnnt_banana', 'j_bnnt_wallnut', 'j_bnnt_matteoo', 'j_bnnt_nil', 'j_bnnt_mafioso', 'j_bnnt_creativeblock', 'j_bnnt_doubleprint', 'j_bnnt_dinosaur', 'j_bnnt_peruvian_rat', 'j_bnnt_escanor', 'j_bnnt_pomni', 'j_bnnt_jokerjk', 'j_bnnt_atom', 'j_bnnt_goldenjoker', 'j_bnnt_baller', 'j_bnnt_jackiechan' }

-- ============================================
-- REEMPLAZAR LOGO DEL TITULO
-- ============================================

local orig_new_image = love.graphics.newImage
love.graphics.newImage = function(path, ...)
    if type(path) == 'string' and path:find('titles') then
        local mod_path = SMODS.current_mod and SMODS.current_mod.path or ''
        local custom = mod_path .. 'Bananatro_icon.png'
        if love.filesystem.getInfo(custom) then
            return orig_new_image(custom, ...)
        end
    end
    return orig_new_image(path, ...)
end

-- ============================================
-- SONIDOS
-- ============================================

SMODS.Sound{
    key = 'zombie_devour',
    path = 'zombie_devour.ogg',
}

SMODS.Sound{
    key = 'zombie_apply',
    path = 'zombie_apply.ogg',
}

SMODS.Sound{
    key = 'jokepooot_buy',
    path = 'jokepooot_buy.ogg',
}

-- ============================================
-- SONIDOS / MUSIC
-- ============================================

-- SFX de Peashooter (suena al dar Xmult por zombie seal)
SMODS.Sound{
    key = 'bnnt_peashooter_sfx',
    path = 'Peashooter.ogg',
}

-- SFX de Sunflower (suena al dar dinero al final de ronda)
SMODS.Sound{
    key = 'bnnt_sunflower_sfx',
    path = 'Sunflower.ogg',
}

-- Musica PvZ: elegir track aleatorio al entrar al boss blind
-- (se guarda en G.GAME.bnnt_pvz_track para que persista durante el blind)
local function bnnt_has_zombie_in_deck()
    if not G.playing_cards then return false end
    for _, c in ipairs(G.playing_cards) do
        if c.seal == 'bnnt_zombie' then return true end
    end
    return false
end

local function bnnt_is_boss_blind()
    return G.GAME and G.GAME.blind
        and G.GAME.blind.config
        and G.GAME.blind.config.blind
        and G.GAME.blind.config.blind.boss
end

SMODS.Sound{
    key = 'bnnt_music_pvz1',
    path = 'pvz1.ogg',
    pitch = 1.0,
    volume = 0.7,
    select_music_track = function(self)
        if bnnt_is_boss_blind() and G.GAME.bnnt_pvz_track == 'bnnt_music_pvz1' then
            return true
        end
        return false
    end
}

SMODS.Sound{
    key = 'bnnt_music_pvz2',
    path = 'pvz2.ogg',
    pitch = 1.0,
    volume = 0.7,
    select_music_track = function(self)
        if bnnt_is_boss_blind() and G.GAME.bnnt_pvz_track == 'bnnt_music_pvz2' then
            return true
        end
        return false
    end
}

SMODS.Sound{
    key = 'bnnt_music_pvz3',
    path = 'pvz3.ogg',
    pitch = 1.0,
    volume = 0.7,
    select_music_track = function(self)
        if bnnt_is_boss_blind() and G.GAME.bnnt_pvz_track == 'bnnt_music_pvz3' then
            return true
        end
        return false
    end
}

-- ============================================
-- ATLAS (IMAGENES)
-- ============================================

SMODS.Atlas{ key = 'Atom',        path = 'Atom.png',        px = 71, py = 95 }
SMODS.Atlas{ key = 'GoldenJoker', path = 'GoldenJoker.png', px = 71, py = 95 }
SMODS.Atlas{ key = 'JackieChan', path = 'JackieChan.png', px = 71, py = 95 }
SMODS.Atlas{ key = 'Baller',      path = 'Baller.png',      px = 71, py = 95 }
-- Ball NO es un atlas de SMODS, se carga directamente con love.graphics



SMODS.Atlas{
    key = 'Peashooter',
    path = 'Peashooter.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Sunflower',
    path = 'Sunflower.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'zombie_seal',
    path = 'zombie.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'WhatsappSeal',
    path = 'WhatsappSeal.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Whatsapp',
    path = 'Whatsapp.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Perrito',
    path = 'Perrito.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'ECQSPMAP',
    path = 'ECQSPMAP.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'JokerJK',
    path = 'JokerJK.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Jokepooot',
    path = 'Jokepot.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Banana_Deck',
    path = 'Banana_Deck.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Glass_Deck',
    path = 'GlassDeck.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'NoTaxes',
    path = 'NoTaxes.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Bananapack',
    path = 'Bananapack.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Bananapack2',
    path = 'Bananapack2.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Bananapack3',
    path = 'Bananapack3.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Bananapack4',
    path = 'Bananapack4.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Rinonera',
    path = 'Rinonera.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Slot',
    path = 'Slot.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Jokerparticle',
    path = 'Jokerparticle.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Banana',
    path = 'Banana.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Papa',
    path = 'Papa.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Matteoo',
    path = 'Matteo.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Nil',
    path = 'Nil.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Mafioso',
    path = 'Mafioso.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'CreativityBlock',
    path = 'CreativityBlock.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'DoublePrint',
    path = 'DoublePrint.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Dinosaur',
    path = 'Dinnosaur.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'PeruvianRat',
    path = 'PR.png',
    px = 142,
    py = 95
}

SMODS.Atlas{
    key = 'White_Hole',
    path = 'White_Hole.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Recover',
    path = 'Recover.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Blind',
    path = 'Blind.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Deaf',
    path = 'Deaf.png',
    px = 71,
    py = 95
}

SMODS.Atlas{
    key = 'Mute',
    path = 'Mute.png',
    px = 71,
    py = 95
}

-- ============================================
-- ZOMBIE SEAL
-- ============================================

SMODS.Seal{
    key = 'zombie',
    atlas = 'zombie_seal',
    loc_txt = {
        name = "Zombie Seal",
        text = {
            "{C:red}20%{} chance to devour",
            "a random card in your hand."
        }
    },
    calculate = function(self, card, context)
        if context.cardarea == G.play and context.before then
            if pseudorandom('zombie_seal') < 0.2 and #G.hand.cards > 0 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local victim = pseudorandom_element(G.hand.cards, pseudoseed('zombie_eat'))
                        if victim then
                            play_sound('bnnt_zombie_devour')
                            victim:start_dissolve()
                        end
                        return true
                    end
                }))
                return {
                    message = "Devoured!",
                    colour = G.C.RED
                }
            end
        end
    end
}

-- ============================================
-- JOKER: PEASHOOTER
-- ============================================

SMODS.Joker{
    key = 'peashooter',
    atlas = 'Peashooter',
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Peashooter',
        text = {
            '{X:mult,C:white} X2 {} Mult per',
            '{c:attention}Zombie Seal{} in your deck.',
            'If none, give a random card',
            'in your hand a {c:attention}Zombie Seal{}.'
        }
    },
    config = { extra = { Xmult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.Xmult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local zombie_count = 0
            for _, c in ipairs(G.playing_cards) do
                if c.seal == 'bnnt_zombie' then
                    zombie_count = zombie_count + 1
                end
            end

            if zombie_count > 0 then
                local total_xmult = math.pow(2, zombie_count)
                return {
                    Xmult = total_xmult,
                    message = "X" .. total_xmult .. " Mult!",
                    colour = G.C.GREEN,
                    sound = 'bnnt_peashooter_sfx'
                }
            else
                if #G.hand.cards > 0 then
                    local target = pseudorandom_element(G.hand.cards, pseudoseed('peashooter_give'))
                    if target and not target.seal then
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                target:set_seal('bnnt_zombie', true, true)
                                return true
                            end
                        }))
                        return {
                            message = "Zombie Seal!",
                            colour = G.C.PURPLE
                        }
                    end
                end
            end
        end
    end
}

-- ============================================
-- JOKER: SUNFLOWER
-- ============================================

SMODS.Joker{
    key = 'sunflower',
    atlas = 'Sunflower',
    pos = {x = 0, y = 0},
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    loc_txt = {
        name = "Sunflower",
        text = {
            "For each {C:attention}Zombie Seal{}",
            "in deck, gain {C:money}$2{}.",
            "If none, apply one to",
            "{C:attention}2 random cards{} in hand."
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and not context.blueprint then
            local zombie_count = 0
            for _, c in ipairs(G.playing_cards) do
                if c.seal == 'bnnt_zombie' then
                    zombie_count = zombie_count + 1
                end
            end

            if zombie_count > 0 then
                ease_dollars(zombie_count * 2)
                return {
                    message = "+" .. (zombie_count * 2) .. "$",
                    colour = G.C.MONEY,
                    sound = 'bnnt_sunflower_sfx'
                }
            else
                -- Aplicar sello a hasta 2 cartas distintas en mano
                local hand_copy = {}
                for i, c in ipairs(G.hand.cards) do
                    if not c.seal then
                        hand_copy[#hand_copy + 1] = c
                    end
                end

                local applied = 0
                for i = 1, math.min(2, #hand_copy) do
                    -- Elegir una carta random de las que quedan
                    local idx = math.random(#hand_copy)
                    local target = hand_copy[idx]
                    table.remove(hand_copy, idx)
                    local t = target
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            t:set_seal('bnnt_zombie', true, true)
                            return true
                        end
                    }))
                    applied = applied + 1
                end

                if applied > 0 then
                    return {
                        message = "Spreading!",
                        colour = G.C.GREEN
                    }
                end
            end
        end
    end
}

-- ============================================
-- JOKER: JOKEPOOOT
-- ============================================

SMODS.Joker{
    key = 'jokepooot',
    atlas = 'Jokepooot',
    rarity = 4,
    cost = 1,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'JOKEPOOOT',
        text = {
            'All Jokers in the shop are {c:red}Rare{}.',
            'Gives {c:money}$#1#{} after each blind',
            'and when any card is sold.',
            'Doubles every blind (max {c:money}$#2#{}).',
            '{c:inactive}(Not compatible with',
            '{c:inactive}Blueprint or Brainstorm)'
        }
    },
    config = { extra = { payout = 2, cap = 20 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.payout, self.config.extra.cap } }
    end,
    buy_func = function(self, card)
        play_sound('bnnt_jokepooot_buy')
    end,
    hidden = true,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.jokepooot_active = true
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.jokepooot_active = false
        card.ability.extra.payout = 2
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false then
            local extra = card.ability.extra or self.config.extra
            local payout = extra.payout
            ease_dollars(payout)
            extra.payout = math.min(payout * 2, extra.cap)
            return {
                message = "+$" .. payout,
                colour = G.C.MONEY
            }
        end
        if context.selling_card then
            local extra = card.ability.extra or self.config.extra
            ease_dollars(extra.payout)
            return {
                message = "+$" .. extra.payout,
                colour = G.C.MONEY
            }
        end
    end,
}

-- ============================================
-- CONSUMIBLE: SLOT MACHINE
-- ============================================

SMODS.Consumable{
    key = 'slotmachine',
    set = 'Spectral',
    atlas = 'Slot',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'Slot Machine',
        text = {
            'Spend {C:money}$3{} to spin.',
            'Two matching: {C:money}+$50{}.',
            '{C:attention}JACKPOT{}: Spawns',
            '{C:legendary}JOKEPOOOT{}!'
        }
    },
    can_use = function(self, card)
        return G.GAME.dollars >= 3
    end,
    use = function(self, card, area, copier)
        ease_dollars(-3)

        local n1 = math.random(1, 9)
        local n2 = math.random(1, 9)
        local n3 = math.random(1, 9)
        local ref = card

        G.E_MANAGER:add_event(Event({ trigger='after', delay=0.1, func=function()
            attention_text({ text=tostring(n1).." ...", scale=1.2, hold=0.9, colour=G.C.WHITE, offset={x=0,y=-2.5}, major=ref })
            return true
        end}))
        G.E_MANAGER:add_event(Event({ trigger='after', delay=1.2, func=function()
            attention_text({ text=n1.." - "..n2.." ...", scale=1.2, hold=0.9, colour=G.C.WHITE, offset={x=0,y=-2.5}, major=ref })
            return true
        end}))
        G.E_MANAGER:add_event(Event({ trigger='after', delay=2.3, func=function()
            attention_text({ text=n1.." - "..n2.." - "..n3, scale=1.2, hold=0.9, colour=G.C.WHITE, offset={x=0,y=-2.5}, major=ref })
            return true
        end}))
        G.E_MANAGER:add_event(Event({ trigger='after', delay=3.4, func=function()
            if n1 == n2 and n2 == n3 then
                attention_text({ text="JACKPOT!!!", scale=1.5, hold=2, colour=G.C.GOLD, offset={x=0,y=-2.5}, major=ref })
                G.E_MANAGER:add_event(Event({ trigger='after', delay=0.5, func=function()
                    if #G.jokers.cards < G.jokers.config.card_limit then
                        local j = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_bnnt_jokepooot', nil)
                        j:add_to_deck()
                        G.jokers:emplace(j)
                        play_sound('bnnt_jokepooot_buy')
                    else
                        attention_text({ text="No Joker space!", scale=0.8, hold=1.5, colour=G.C.RED, offset={x=0,y=-2.5}, major=ref })
                    end
                    return true
                end}))
            elseif n1==n2 or n2==n3 or n1==n3 then
                attention_text({ text="Winner! +$50", scale=1.0, hold=1.5, colour=G.C.MONEY, offset={x=0,y=-2.5}, major=ref })
                ease_dollars(50)
            else
                attention_text({ text="Loser!", scale=1.0, hold=1.5, colour=G.C.RED, offset={x=0,y=-2.5}, major=ref })
            end
            return true
        end}))
    end
}

-- ============================================
-- JOKER: RIÑONERA
-- ============================================

SMODS.Joker{
    key = 'rinonera',
    atlas = 'Rinonera',
    pos = {x = 0, y = 0},
    rarity = 3,
    cost = 10,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'Riñonera',
        text = {
            '{C:attention}+3{} Joker slots.',
            '{C:attention}+2{} Consumable slots.',
            '{C:inactive}(Lost when sold or destroyed)',
            '{C:inactive}(No Blueprint or Brainstorm)'
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    add_to_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.jokers.config.card_limit = G.jokers.config.card_limit + 3
            G.consumeables.config.card_limit = G.consumeables.config.card_limit + 2
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.jokers.config.card_limit = math.max(1, G.jokers.config.card_limit - 3)
            G.consumeables.config.card_limit = math.max(1, G.consumeables.config.card_limit - 2)
        end
    end,
}

-- ============================================
-- JOKER: NO TAXES
-- ============================================

SMODS.Joker{
    key = 'notaxes',
    atlas = 'NoTaxes',
    rarity = 3,
    cost = 6,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'No Taxes',
        text = {
            '{C:attention}#1#{} free reroll(s) left.',
            'Whenever you lose money,',
            'recover {C:money}50%{} of it.',
        }
    },
    config = { extra = { free_rerolls = 3 } },
    loc_vars = function(self, info_queue, card)
        -- Usar self.config.extra para que funcione antes de comprar
        local rerolls = self.config.extra.free_rerolls
        if card and card.ability and card.ability.extra then
            rerolls = card.ability.extra.free_rerolls
        end
        return { vars = { rerolls } }
    end,
    add_to_deck = function(self, card, from_debuff)
        -- Contar cuantos No Taxes hay ya en el deck
        local count = 0
        if G.jokers then
            for _, c in ipairs(G.jokers.cards) do
                if c.config.center.key == 'j_bnnt_notaxes' then
                    count = count + 1
                end
            end
        end
        if count >= 2 then
            -- TROLLEO: PAY THE BILLS - destruir TODOS los No Taxes
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.3,
                func = function()
                    local to_destroy = {}
                    for _, c in ipairs(G.jokers.cards) do
                        if c.config.center.key == 'j_bnnt_notaxes' then
                            to_destroy[#to_destroy + 1] = c
                        end
                    end
                    for _, c in ipairs(to_destroy) do
                        attention_text({
                            text = 'PAY THE BILLS!',
                            scale = 0.9,
                            hold = 2.0,
                            colour = G.C.RED,
                            offset = {x = 0, y = -2.5},
                            major = c
                        })
                    end
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 2.2,
                func = function()
                    local to_destroy = {}
                    for _, c in ipairs(G.jokers.cards) do
                        if c.config.center.key == 'j_bnnt_notaxes' then
                            to_destroy[#to_destroy + 1] = c
                        end
                    end
                    for _, c in ipairs(to_destroy) do
                        c:start_dissolve()
                    end
                    G.GAME.notaxes_active = false
                    return true
                end
            }))
        else
            G.GAME.notaxes_active = true
            card.ability.extra.free_rerolls = 3
            if G.GAME.current_round then
                G.GAME.current_round.reroll_cost = 0
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        -- Solo desactivar si no queda ningun otro No Taxes
        local remaining = 0
        if G.jokers then
            for _, c in ipairs(G.jokers.cards) do
                if c ~= card and c.config.center.key == 'j_bnnt_notaxes' then
                    remaining = remaining + 1
                end
            end
        end
        if remaining == 0 then
            G.GAME.notaxes_active = false
        end
    end,
    calculate = function(self, card, context)
        if context.ending_shop and G.GAME.notaxes_active then
            for _, c in ipairs(G.jokers.cards) do
                if c.config.center.key == 'j_bnnt_notaxes' then
                    c.ability.extra.free_rerolls = 3
                end
            end
            G.GAME.current_round.reroll_cost = 0
        end
    end
}

-- ============================================
-- DECK: BANANA DECK
-- ============================================

SMODS.Back{
    key = 'banana_deck',
    atlas = 'Banana_Deck',
    loc_txt = {
        name = 'Banana Deck',
        text = {
            'Start with a {c:attention}random Bananatro Joker{}.',
            '{c:green}Bananatro{} Jokers are more',
            'likely to appear in the shop.'
        }
    },
    config = {},
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                local chosen_key = pseudorandom_element(MOD_JOKERS, pseudoseed('banana_deck_start'))
                local joker = create_card('Joker', G.jokers, nil, nil, nil, nil, chosen_key, nil)
                joker:add_to_deck()
                G.jokers:emplace(joker)
                if chosen_key == 'j_bnnt_jokepooot' then
                    play_sound('bnnt_jokepooot_buy')
                end
                return true
            end
        }))
    end
}

-- ============================================
-- DECK: GLASS DECK
-- ============================================

SMODS.Back{
    key = 'glass_deck',
    atlas = 'Glass_Deck',

    loc_txt = {
        name = 'Glass Deck',
        text = {
            'Joker Slot Limit: 4',
            'Start with {C:attention}Overstock{}',
            'Shop has {C:attention}+4{} booster packs.',
            'All cards are {C:attention}Glass Cards{}.'
        }
    },

    apply = function(self)

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,

            func = function()

                -- Glass cards
                for _, card in ipairs(G.playing_cards) do
                    card:set_ability(G.P_CENTERS.m_glass)
                end

                -- Joker limit
                G.jokers.config.card_limit = 4

                -- Overstock
                G.GAME.used_vouchers['v_overstock_norm'] = true
                G.GAME.current_round.voucher = 'v_overstock_norm'

                if G.P_CENTERS['v_overstock_norm'] then
                    G.P_CENTERS['v_overstock_norm']:apply_to_run({
                        config = G.P_CENTERS['v_overstock_norm'].config
                    })
                end

                -- Booster packs
                G.GAME.shop.booster_max = 4

                return true
            end
        }))
    end
}

-- ============================================
-- BOOSTERS: BANANA PACKS
-- ============================================

SMODS.Booster{
    key = 'bananapack',
    atlas = 'Bananapack',
    pos = {x = 0, y = 0},
    cost = 4,
    weight = 1,
    kind = 'BananaPack',
    config = { extra = 2, choose = 1 },
    loc_txt = {
        name = 'Banana Pack',
        group_name = 'Bananatro Pack',
        text = {
            'Choose {C:attention}#2#{} of {C:attention}#1#{}',
            '{C:green}Bananatro{} Jokers to add',
            'to your collection.'
        }
    },
    create_card = function(self, card, i)
        local key = pseudorandom_element(MOD_JOKERS, pseudoseed('bpack_'..i))
        return SMODS.create_card({
            set = 'Joker',
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false,
            key = key,
            key_append = 'bpk'
        })
    end
}

SMODS.Booster{
    key = 'bananapack2',
    atlas = 'Bananapack2',
    pos = {x = 0, y = 0},
    cost = 6,
    weight = 0.6,
    kind = 'BananaPack',
    config = { extra = 3, choose = 1 },
    loc_txt = {
        name = 'Jumbo Banana Pack',
        group_name = 'Bananatro Pack',
        text = {
            'Choose {C:attention}#2#{} of {C:attention}#1#{}',
            '{C:green}Bananatro{} Jokers to add',
            'to your collection.'
        }
    },
    create_card = function(self, card, i)
        local key = pseudorandom_element(MOD_JOKERS, pseudoseed('bpack2_'..i))
        return SMODS.create_card({
            set = 'Joker',
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false,
            key = key,
            key_append = 'bpk2'
        })
    end
}

SMODS.Booster{
    key = 'bananapack3',
    atlas = 'Bananapack3',
    pos = {x = 0, y = 0},
    cost = 8,
    weight = 0.3,
    kind = 'BananaPack',
    config = { extra = 4, choose = 2 },
    loc_txt = {
        name = 'Mega Banana Pack',
        group_name = 'Bananatro Pack',
        text = {
            'Choose {C:attention}#2#{} of {C:attention}#1#{}',
            '{C:green}Bananatro{} Jokers to add',
            'to your collection.'
        }
    },
    create_card = function(self, card, i)
        local key = pseudorandom_element(MOD_JOKERS, pseudoseed('bpack3_'..i))
        return SMODS.create_card({
            set = 'Joker',
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false,
            key = key,
            key_append = 'bpk3'
        })
    end
}

SMODS.Booster{
    key = 'bananapack4',
    atlas = 'Bananapack4',
    pos = {x = 0, y = 0},
    cost = 10,
    weight = 0.15,
    kind = 'BananaPack',
    config = { extra = 6, choose = 2 },
    loc_txt = {
        name = 'Mega Banana Pack 2',
        group_name = 'Bananatro Pack',
        text = {
            'Choose {C:attention}#2#{} of {C:attention}#1#{}',
            '{C:green}Bananatro{} Jokers to add',
            'to your collection.'
        }
    },
    create_card = function(self, card, i)
        local key = pseudorandom_element(MOD_JOKERS, pseudoseed('bpack4_'..i))
        return SMODS.create_card({
            set = 'Joker',
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false,
            key = key,
            key_append = 'bpk4'
        })
    end
}

-- ============================================
-- JOKER: JOKER PARTICLE
-- ============================================

SMODS.Joker{
    key = 'particle',
    atlas = 'Jokerparticle',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Joker Particle',
        text = {
            '{C:mult}+1{} Mult.',
            'Each round, gain a random',
            '{C:mult}+#1#{} Mult (1-100).',
            '{C:inactive}(Currently {C:mult}+#2#{}{C:inactive} Mult accumulated)'
        }
    },
    config = { extra = { accumulated_mult = 0 } },
    loc_vars = function(self, info_queue, card)
        local acc = 0
        if card and card.ability and card.ability.extra then
            acc = card.ability.extra.accumulated_mult
        end
        local rand_preview = math.random(1, 100)
        return { vars = { rand_preview, acc } }
    end,
    calculate = function(self, card, context)
        -- Grant base +1 mult and accumulated mult during scoring
        if context.joker_main then
            local total = 1 + card.ability.extra.accumulated_mult
            return {
                mult = total,
                message = '+' .. total .. ' Mult',
                colour = G.C.MULT
            }
        end
        -- At end of round, roll a random mult and accumulate it
        if context.end_of_round and context.game_over == false and not context.blueprint then
            local roll = math.random(1, 100)
            card.ability.extra.accumulated_mult = card.ability.extra.accumulated_mult + roll
            return {
                message = '+' .. roll .. ' gained!',
                colour = G.C.MULT
            }
        end
    end
}

-- ============================================
-- JOKER: BANANA
-- ============================================

SMODS.Joker{
    key = 'banana',
    atlas = 'Banana',
    pos = {x = 0, y = 0},
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    brainstorm_compat = true,
    eternal_compat = false,
    loc_txt = {
        name = 'Banana',
        text = {
            'Banana.',
            '{C:mult}+6.4{} Mult, plus {C:mult}+#1#{}',
            'Mult from Jokers/Consumables sold.',
            '{C:green}1 in 100{} chance to be',
            '{C:red}destroyed{} each round.'
        }
    },
    config = { extra = { bonus_mult = 0 } },
    loc_vars = function(self, info_queue, card)
        local bonus = 0
        if card and card.ability and card.ability.extra then
            bonus = card.ability.extra.bonus_mult
        end
        return { vars = { bonus } }
    end,
    calculate = function(self, card, context)
        -- Apply +6.4 + bonus mult during scoring
        if context.joker_main then
            local total = 6.4 + (card.ability.extra.bonus_mult or 0)
            return {
                mult = total,
                message = '+' .. total .. ' Mult',
                colour = G.C.MULT
            }
        end
        -- Gain +1 mult when any Joker or Consumable is sold
        if context.selling_card and not context.blueprint then
            local sold = context.card
            if sold and sold.config and sold.config.center then
                local s = sold.config.center.set
                if s == 'Joker' or s == 'Tarot' or s == 'Spectral' or s == 'Planet' then
                    card.ability.extra.bonus_mult = card.ability.extra.bonus_mult + 1
                    return {
                        message = '+1 Mult!',
                        colour = G.C.MULT
                    }
                end
            end
        end
        -- 1/100 chance to be destroyed at end of round
        if context.end_of_round and context.game_over == false and not context.blueprint then
            if pseudorandom('banana_destroy') < 0.01 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        attention_text({
                            text = 'Rotten!',
                            scale = 1.2,
                            hold = 1.5,
                            colour = G.C.RED,
                            offset = {x = 0, y = -2.5},
                            major = card
                        })
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        card:start_dissolve()
                        return true
                    end
                }))
                return {
                    message = 'Rotten!',
                    colour = G.C.RED
                }
            else
                return {
                    message = 'Still fresh!',
                    colour = G.C.GREEN
                }
            end
        end
    end
}

-- ============================================
-- JOKER: WALLNUT (PAPA)
-- ============================================

local function wallnut_apply_eternal(wallnut_card)
    if not G.jokers then return end
    for _, jcard in ipairs(G.jokers.cards) do
        if jcard ~= wallnut_card then
            jcard.ability.eternal = true
        end
    end
end

local function wallnut_remove_eternal()
    if not G.jokers then return end
    for _, jcard in ipairs(G.jokers.cards) do
        if not jcard.ability.bnnt_was_eternal then
            jcard.ability.eternal = false
        end
        jcard.ability.bnnt_was_eternal = nil
    end
end

SMODS.Joker{
    key = 'wallnut',
    atlas = 'Papa',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 7,
    blueprint_compat = false,
    brainstorm_compat = false,
    eternal_compat = true,
    loc_txt = {
        name = 'Wallnut',
        text = {
            'All other Jokers become',
            '{C:attention}Eternal{}.',
            '{C:inactive}(No Blueprint or Brainstorm)'
        }
    },
    config = {},
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    add_to_deck = function(self, card, from_debuff)
        if G.jokers then
            for _, jcard in ipairs(G.jokers.cards) do
                if jcard ~= card then
                    jcard.ability.bnnt_was_eternal = jcard.ability.eternal or false
                    jcard.ability.eternal = true
                end
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        wallnut_remove_eternal()
    end,
    calculate = function(self, card, context)
        -- Aplicar eternal a jokers nuevos que lleguen al deck
        if context.end_of_round and context.game_over == false and not context.blueprint then
            for _, jcard in ipairs(G.jokers.cards) do
                if jcard ~= card and not jcard.ability.eternal then
                    jcard.ability.bnnt_was_eternal = false
                    jcard.ability.eternal = true
                end
            end
        end
    end
}

-- ============================================
-- JOKER: MATTEOO (PLASMA DECK EN JOKER)
-- ============================================

SMODS.Joker{
    key = 'matteoo',
    atlas = 'Matteoo',
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Matteoo',
        text = {
            'If Chips and Mult are',
            '{C:attention}unequal{}, balance them.',
            '{C:inactive}Average both to same value'
        }
    },
    calculate = function(self, card, context)
        if context.joker_main then
            -- Obtener los chips y mult actuales
            local current_chips = context.chips or 0
            local current_mult = context.mult or 0
            
            -- Verificar si están desiguales
            if current_chips ~= current_mult then
                -- Calcular el promedio
                local average = math.floor((current_chips + current_mult) / 2)
                
                -- Retornar los cambios necesarios para igualarlos
                local chips_diff = average - current_chips
                local mult_diff = average - current_mult
                
                return {
                    chips = chips_diff,
                    mult = mult_diff,
                    message = "Balanced! " .. average,
                    colour = G.C.BLUE
                }
            else
                -- Si ya están iguales, no hacer nada pero mostrar mensaje
                return {
                    message = "Already balanced!",
                    colour = G.C.GREEN
                }
            end
        end
    end
}

-- ============================================
-- JOKER: NIL?
-- ============================================

SMODS.Joker{
    key = 'nil',
    atlas = 'Nil',
    rarity = 4,
    cost = 0,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'Nil?',
        text = {
            '{C:green}1/10{} chance to skip',
            'directly to {C:attention}Ante 8{}',
            'and be {C:red}destroyed{}.',
            '{C:inactive}(yes, really)'
        }
    },
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and not context.blueprint then
            if pseudorandom('nil_gamble') < 0.1 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        attention_text({ text="SEE YA!", scale=1.5, hold=2.5, colour=G.C.GOLD, offset={x=0,y=-2.5}, major=card })
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 2.0,
                    func = function()
                        card:start_dissolve()
                        if G.GAME.round_resets.ante < 8 then
                            G.GAME.round_resets.ante = 7
                            G.GAME.ante = 7
                        end
                        return true
                    end
                }))
                return {
                    message = "Ante 8!",
                    colour = G.C.RED
                }
            end
        end
    end
}

-- ============================================
-- JOKER: MAFIOSO
-- ============================================

SMODS.Joker{
    key = 'mafioso',
    atlas = 'Mafioso',
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Mafioso',
        text = {
            "You're mine!",
            '+22 mult per {C:attention}Enhanced{}',
            'card in {C:attention}hand{}.'
        }
    },
    calculate = function(self, card, context)
        if context.joker_main then
            local enhanced_count = 0
            for _, c in ipairs(G.hand.cards) do
                if c.config.center and c.config.center.key ~= 'c_base' then
                    enhanced_count = enhanced_count + 1
                end
            end
            if enhanced_count > 0 then
                return {
                    mult = enhanced_count * 22,
                    message = "+" .. (enhanced_count * 22) .. " mult",
                    colour = G.C.RED
                }
            end
        end
    end
}

-- ============================================
-- JOKER: CREATIVITY BLOCK
-- ============================================

SMODS.Joker{
    key = 'creativeblock',
    atlas = 'CreativityBlock',
    rarity = 3,
    cost = 7,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Creativity Block',
        text = {
            'Retriggers the',
            '{C:attention}Rightmost Joker{}.',
            '{C:inactive}(No Blueprint or Brainstorm)'
        }
    },
    calculate = function(self, card, context)
        -- Usar el context oficial de retrigger de SMODS
        if context.retrigger_joker_check then
            local other = context.other_card
            if not other then return end

            -- Solo retriggerear el joker que esta en la ultima posicion (el mas a la derecha)
            local rightmost = G.jokers.cards[#G.jokers.cards]

            -- No retriggerearse a si mismo
            if other == rightmost and other ~= card then
                return { repetitions = 1 }
            end
        end
    end
}

-- ============================================
-- JOKER: DOUBLEPRINT (RETRIGGER OFICIAL SMODS)
-- ============================================

SMODS.Joker{
    key = 'doubleprint',
    atlas = 'DoublePrint',
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'DoublePrint',
        text = {
            'Each {C:attention}Joker to the right{}',
            'triggers {C:attention}one extra time{}.'
        }
    },
    calculate = function(self, card, context)
        -- API oficial de SMODS para retrigger de jokers
        if context.retrigger_joker_check then
            local other = context.other_card
            if not other then return end

            -- Encontrar indices de DoublePrint y del joker objetivo
            local dp_idx, other_idx
            for i, jcard in ipairs(G.jokers.cards) do
                if jcard == card then dp_idx = i end
                if jcard == other then other_idx = i end
            end

            -- Retriggerear solo jokers a la DERECHA de DoublePrint
            if dp_idx and other_idx and other_idx > dp_idx then
                return { repetitions = 1 }
            end
        end
    end
}
-- ============================================
-- JOKER: DINOSAUR
-- ============================================

SMODS.Joker{
    key = 'dinosaur',
    atlas = 'Dinosaur',
    rarity = 2,
    cost = 5,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'Dinosaur',
        text = {
            '1/20 chance to be extinct',
            'and level up a random hand by 10.'
        }
    },
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false then
            if pseudorandom('dinosaur_extinct') < 0.05 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        attention_text({ text="EXTINCT!", scale=1.2, hold=1.5, colour=G.C.RED, offset={x=0,y=-2.5}, major=card })
                        
                        -- Elegir una mano aleatoria
                        local hands = {}
                        for hand_name, _ in pairs(G.GAME.hands) do
                            table.insert(hands, hand_name)
                        end
                        
                        if #hands > 0 then
                            local chosen_hand = hands[math.random(#hands)]
                            G.GAME.hands[chosen_hand].level = (G.GAME.hands[chosen_hand].level or 1) + 10
                            attention_text({ text=chosen_hand .. " +10 lvl!", scale=1.0, hold=1.5, colour=G.C.BLUE, offset={x=0,y=-1.5}, major=card })
                        end
                        
                        card:start_dissolve()
                        return true
                    end
                }))
            end
        end
    end
}

-- ============================================
-- JOKER: PERUVIAN RAT
-- ============================================

SMODS.Joker{
    key = 'peruvian_rat',
    atlas = 'PeruvianRat',
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Peruvian Rat',
        text = {
            '{C:mult}+100{} Mult.',
            '{C:red}1/3{} chance to be',
            'destroyed at end of round.',
            'Give {C:money}$3{} when destroyed.'
        }
    },
    calculate = function(self, card, context)
        -- Dar +1000 mult durante la puntuación
        if context.joker_main then
            -- Animar el bombeo
            card:juice_up(0.3, 0.5)
            
            return {
                mult = 100,
                message = '+100 Mult!',
                colour = G.C.MULT
            }
        end
        
        -- Al final de la ronda, 1/4 de probabilidad de ser destruido
        if context.end_of_round and context.game_over == false then
            if pseudorandom('peruvian_rat_death') < 0.333 then
                -- Dar $3 al morir
                ease_dollars(3)
                
                G.E_MANAGER:add_event(Event({
                    func = function()
                        attention_text({
                            text = 'Died! +$3',
                            scale = 1.2,
                            hold = 1.5,
                            colour = G.C.MONEY,
                            offset = {x = 0, y = -2.5},
                            major = card
                        })
                        return true
                    end
                }))
                
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        card:start_dissolve()
                        return true
                    end
                }))
                
                return {
                    message = "RIP Rat",
                    colour = G.C.RED
                }
            end
        end
    end
}

-- ============================================
-- CONSUMIBLE: WHITE HOLE (TAROT)
-- ============================================

SMODS.Consumable{
    key = 'whitehole',
    set = 'Tarot',
    atlas = 'White_Hole',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'White Hole',
        text = {
            'Create {C:attention}3{} {C:spectral}Negative{}',
            '{C:spectral}Spectral{} cards.'
        }
    },
    can_use = function(self, card)
        -- Negative cards don't take up consumable slots, so always usable
        return true
    end,
    use = function(self, card, area, copier)
        for i = 1, 3 do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15 * i,
                func = function()
                    local spectral = create_card('Spectral', G.consumeables, nil, nil, nil, nil, nil, nil)
                    spectral:set_edition({negative = true}, true, true)
                    spectral:add_to_deck()
                    G.consumeables:emplace(spectral)
                    return true
                end
            }))
        end
    end
}

-- ============================================
-- SPECTRAL: RECOVER
-- ============================================

SMODS.Consumable{
    key = 'recover',
    set = 'Spectral',
    atlas = 'Recover',
    pos = {x = 0, y = 0},
    cost = 4,
    loc_txt = {
        name = 'Recover',
        text = {
            'Restore {C:attention}Hand Size{}',
            'to its base value.',
            'Spawn a random',
            '{C:spectral}Spectral{} card.'
        }
    },
    can_use = function(self, card)
        return true
    end,
    use = function(self, card, area, copier)
        -- Restaurar hand size al valor base (sin modificadores de jokers)
        G.E_MANAGER:add_event(Event({
            func = function()
                -- G.GAME.starting_params.hand_size es el hand size base sin modificadores
                local base = G.GAME.starting_params.hand_size or 8
                local current = G.hand.config.card_limit
                local restored = base - current
                if restored > 0 then
                    G.hand.config.card_limit = base
                    G.GAME.hand_size = base
                    attention_text({
                        text = '+' .. restored .. ' Hand Size!',
                        scale = 1.0,
                        hold = 1.5,
                        colour = G.C.GREEN,
                        offset = {x = 0, y = -2.5},
                        major = G.hand
                    })
                else
                    attention_text({
                        text = 'Already full!',
                        scale = 1.0,
                        hold = 1.2,
                        colour = G.C.WHITE,
                        offset = {x = 0, y = -2.5},
                        major = G.hand
                    })
                end
                return true
            end
        }))
        -- Spawnear una carta espectral aleatoria
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                if #G.consumeables.cards < G.consumeables.config.card_limit then
                    local spectral = create_card('Spectral', G.consumeables, nil, nil, nil, nil, nil, nil)
                    spectral:add_to_deck()
                    G.consumeables:emplace(spectral)
                end
                return true
            end
        }))
    end
}

-- ============================================
-- TAROT: THE BLIND
-- ============================================

SMODS.Consumable{
    key = 'theblind',
    set = 'Tarot',
    atlas = 'Blind',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'The Blind',
        text = {
            'Creates a random',
            '{C:green}Bananatro{} Joker.'
        }
    },
    can_use = function(self, card)
        return G.jokers and #G.jokers.cards < G.jokers.config.card_limit
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            func = function()
                local key = pseudorandom_element(MOD_JOKERS, pseudoseed('theblind_pick'))
                local joker = create_card('Joker', G.jokers, nil, nil, nil, nil, key, nil)
                joker:add_to_deck()
                G.jokers:emplace(joker)
                return true
            end
        }))
    end
}

-- ============================================
-- TAROT: THE DEAF
-- ============================================

SMODS.Consumable{
    key = 'thedeaf',
    set = 'Tarot',
    atlas = 'Deaf',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'The Deaf',
        text = {
            'Creates a {C:dark_edition}Negative{}',
            'random {C:green}Bananatro{} Joker.'
        }
    },
    can_use = function(self, card)
        -- Negative jokers don't take a slot, but need at least 1 joker space to emplace
        return G.jokers ~= nil
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            func = function()
                local key = pseudorandom_element(MOD_JOKERS, pseudoseed('thedeaf_pick'))
                local joker = create_card('Joker', G.jokers, nil, nil, nil, nil, key, nil)
                joker:set_edition({negative = true}, true, true)
                joker:add_to_deck()
                G.jokers:emplace(joker)
                return true
            end
        }))
    end
}

-- ============================================
-- TAROT: THE MUTE
-- ============================================

SMODS.Consumable{
    key = 'themute',
    set = 'Tarot',
    atlas = 'Mute',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'The Mute',
        text = {
            'Creates a {C:poly}Polychrome{}',
            'random {C:green}Bananatro{} Joker.'
        }
    },
    can_use = function(self, card)
        return G.jokers and #G.jokers.cards < G.jokers.config.card_limit
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            func = function()
                local key = pseudorandom_element(MOD_JOKERS, pseudoseed('themute_pick'))
                local joker = create_card('Joker', G.jokers, nil, nil, nil, nil, key, nil)
                joker:set_edition({polychrome = true}, true, true)
                joker:add_to_deck()
                G.jokers:emplace(joker)
                return true
            end
        }))
    end
}

-----------------------------------------------
-- Forzar Jokers raros en la tienda si JOKEPOOOT está activo
local orig_create_card = create_card
function create_card(type, deck, legendary, rarity, skip_materialize, soulable, key, key_append)
    if G.GAME and G.GAME.jokepooot_active
    and type == 'Joker'
    and key_append == 'sho' then
        rarity = 3
    end

    if G.GAME and G.GAME.selected_back
    and G.GAME.selected_back.key == 'bnnt_banana_deck'
    and type == 'Joker'
    and key_append == 'sho'
    and pseudorandom('banana_shop_boost') < 0.4 then
        key = pseudorandom_element(MOD_JOKERS, pseudoseed('banana_shop_pick'))
    end

    return orig_create_card(type, deck, legendary, rarity, skip_materialize, soulable, key, key_append)
end

-- Sonido al aplicar Zombie Seal (con cola para evitar solapamiento)
local zombie_sound_queue = 0
local orig_set_seal = Card.set_seal
function Card:set_seal(seal, silent, immediate)
    orig_set_seal(self, seal, silent, immediate)
    if seal == 'bnnt_zombie' then
        local delay = zombie_sound_queue * 0.5
        zombie_sound_queue = zombie_sound_queue + 1
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = delay,
            func = function()
                play_sound('bnnt_zombie_apply')
                zombie_sound_queue = math.max(0, zombie_sound_queue - 1)
                return true
            end
        }))
    end
end

-- 3 rerolls gratis por tienda con No Taxes
local orig_reroll_shop = G.FUNCS.reroll_shop
G.FUNCS.reroll_shop = function(e)
    if G.GAME and G.GAME.notaxes_active then
        local notaxes_card = nil
        for _, c in ipairs(G.jokers.cards) do
            if c.config.center.key == 'j_bnnt_notaxes'
            and c.ability.extra.free_rerolls > 0 then
                notaxes_card = c
                break
            end
        end
        if notaxes_card then
            G.GAME.current_round.reroll_cost = 0
            orig_reroll_shop(e)
            notaxes_card.ability.extra.free_rerolls = notaxes_card.ability.extra.free_rerolls - 1
            local any_left = false
            for _, c in ipairs(G.jokers.cards) do
                if c.config.center.key == 'j_bnnt_notaxes'
                and c.ability.extra.free_rerolls > 0 then
                    any_left = true
                    break
                end
            end
            if not any_left then
                G.GAME.current_round.reroll_cost = math.max(1, G.GAME.round_resets.reroll_cost or 5)
            end
            return
        end
    end
    orig_reroll_shop(e)
end

-- Resetear rerolls gratis al entrar a la tienda
local orig_start_shop = G.FUNCS.start_shop or function() end
G.FUNCS.start_shop = function(e)
    orig_start_shop(e)
    if G.GAME and G.GAME.notaxes_active then
        for _, c in ipairs(G.jokers.cards) do
            if c.config.center.key == 'j_bnnt_notaxes' then
                c.ability.extra.free_rerolls = 3
            end
        end
        G.GAME.current_round.reroll_cost = 0
    end
end

-- Recuperar 50% cuando se pierde dinero con No Taxes
local orig_ease_dollars = ease_dollars
function ease_dollars(amount, instant)
    orig_ease_dollars(amount, instant)
    if G.GAME and G.GAME.notaxes_active and amount < 0 then
        local recovery = math.floor(math.abs(amount) * 0.5)
        if recovery > 0 then
            orig_ease_dollars(recovery, instant)
            G.E_MANAGER:add_event(Event({
                func = function()
                    attention_text({
                        text = '+$' .. recovery,
                        scale = 0.8,
                        hold = 1,
                        colour = G.C.MONEY,
                        offset = {x = 0, y = -2},
                        major = G.jokers
                    })
                    return true
                end
            }))
        end
    end
end


-- ============================================
-- JOKER DISPLAY SUPPORT
-- ============================================

if JokerDisplay then
    -- PEASHOOTER: shows X2^n mult based on zombie seal count
    JokerDisplay.Definitions['j_bnnt_peashooter'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'label' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local zombie_count = 0
            if G.playing_cards then
                for _, c in ipairs(G.playing_cards) do
                    if c.seal == 'bnnt_zombie' then zombie_count = zombie_count + 1 end
                end
            end
            if zombie_count > 0 then
                card.joker_display_values.label = 'X' .. math.pow(2, zombie_count)
            else
                card.joker_display_values.label = 'No Seals'
            end
        end
    }

    -- SUNFLOWER: shows $ earned per round
    JokerDisplay.Definitions['j_bnnt_sunflower'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'dollars' }
        },
        text_config = { colour = G.C.MONEY },
        calc_function = function(card)
            local zombie_count = 0
            if G.playing_cards then
                for _, c in ipairs(G.playing_cards) do
                    if c.seal == 'bnnt_zombie' then zombie_count = zombie_count + 1 end
                end
            end
            card.joker_display_values.dollars = zombie_count > 0 and ('+$' .. zombie_count * 2) or 'Spreading!'
        end
    }

    -- JOKEPOOOT: shows current payout
    JokerDisplay.Definitions['j_bnnt_jokepooot'] = {
        text = {
            { text = '+$' },
            { ref_table = 'card.ability.extra', ref_value = 'payout' }
        },
        text_config = { colour = G.C.MONEY }
    }

    -- JOKER PARTICLE: shows total mult
    JokerDisplay.Definitions['j_bnnt_particle'] = {
        text = {
            { text = '+' },
            { ref_table = 'card.joker_display_values', ref_value = 'total' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local acc = (card.ability and card.ability.extra and card.ability.extra.accumulated_mult) or 0
            card.joker_display_values.total = 1 + acc
        end
    }

    -- BANANA: shows current total mult
    JokerDisplay.Definitions['j_bnnt_banana'] = {
        text = {
            { text = '+' },
            { ref_table = 'card.joker_display_values', ref_value = 'total' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local bonus = (card.ability and card.ability.extra and card.ability.extra.bonus_mult) or 0
            card.joker_display_values.total = 6.4 + bonus
        end
    }

    -- MAFIOSO: shows current mult from hand
    JokerDisplay.Definitions['j_bnnt_mafioso'] = {
        text = {
            { text = '+' },
            { ref_table = 'card.joker_display_values', ref_value = 'mult' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local count = 0
            if G.hand and G.hand.cards then
                for _, c in ipairs(G.hand.cards) do
                    if c.config.center and c.config.center.key ~= 'c_base' then
                        count = count + 1
                    end
                end
            end
            card.joker_display_values.mult = count * 22
        end
    }

    -- PERUVIAN RAT: shows mult and death chance
    JokerDisplay.Definitions['j_bnnt_peruvian_rat'] = {
        text = {
            { text = '+100' }
        },
        text_config = { colour = G.C.MULT },
        extra = {
            {
                { text = '(' },
                { ref_table = 'card.joker_display_values', ref_value = 'odds' },
                { text = ')' }
            }
        },
        extra_config = { colour = G.C.GREEN, scale = 0.3 },
        calc_function = function(card)
            card.joker_display_values.odds = '1 in 3'
        end
    }

    -- DINOSAUR: shows extinction chance
    JokerDisplay.Definitions['j_bnnt_dinosaur'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'label' }
        },
        text_config = { colour = G.C.RED },
        calc_function = function(card)
            card.joker_display_values.label = '1 in 20'
        end
    }

    -- NIL?: shows trigger chance
    JokerDisplay.Definitions['j_bnnt_nil'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'label' }
        },
        text_config = { colour = G.C.RED },
        calc_function = function(card)
            card.joker_display_values.label = '1 in 10'
        end
    }

    -- NO TAXES: shows free rerolls left
    JokerDisplay.Definitions['j_bnnt_notaxes'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'rerolls' },
            { text = ' free rerolls' }
        },
        text_config = { colour = G.C.GREEN },
        calc_function = function(card)
            local r = (card.ability and card.ability.extra and card.ability.extra.free_rerolls) or 0
            card.joker_display_values.rerolls = r
        end
    }

    -- ESCANOR (DEV. DOG): sin valor numerico que mostrar
    JokerDisplay.Definitions['j_bnnt_escanor'] = {
        text = {
            { text = 'On Blind' }
        },
        text_config = { colour = G.C.PURPLE }
    }

    -- EL CHICO QUE SE PARECE MUCHO A POMNI: muestra usos restantes
    JokerDisplay.Definitions['j_bnnt_pomni'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'uses' },
            { text = ' use(s)' }
        },
        text_config = { colour = G.C.GREEN },
        calc_function = function(card)
            local uses = (card.ability and card.ability.extra and card.ability.extra.uses) or 0
            card.joker_display_values.uses = uses
        end
    }

    -- JOKER?: muestra el Xmult actual
    JokerDisplay.Definitions['j_bnnt_jokerjk'] = {
        text = {
            { text = 'X' },
            { ref_table = 'card.joker_display_values', ref_value = 'xmult' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local val = (card.ability and card.ability.extra and card.ability.extra.current_xmult) or 1
            card.joker_display_values.xmult = val
        end
    }

    -- ATOM: muestra probabilidad
    JokerDisplay.Definitions['j_bnnt_atom'] = {
        text = {
            { text = '1 in 2' }
        },
        text_config = { colour = G.C.GREEN }
    }

    -- GOLDEN JOKER: muestra oro en mano y Xmult resultante
    JokerDisplay.Definitions['j_bnnt_goldenjoker'] = {
        text = {
            { text = 'X' },
            { ref_table = 'card.joker_display_values', ref_value = 'xmult' },
            { text = '  ' },
            { text = '+$' },
            { ref_table = 'card.joker_display_values', ref_value = 'dollars' }
        },
        text_config = { colour = G.C.MONEY },
        calc_function = function(card)
            local count = 0
            if G.hand and G.hand.cards then
                for _, c in ipairs(G.hand.cards) do
                    if c.ability.name == 'Gold Card' then count = count + 1 end
                end
            end
            card.joker_display_values.xmult = string.format('%.2f', 1.5 ^ count)
            card.joker_display_values.dollars = count * 3
        end
    }

    -- JACK-IE CHAN: muestra Xmult segun jacks en mano
    JokerDisplay.Definitions['j_bnnt_jackiechan'] = {
        text = {
            { text = 'X' },
            { ref_table = 'card.joker_display_values', ref_value = 'xmult' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            local count = 0
            if G.play and G.play.cards then
                for _, c in ipairs(G.play.cards) do
                    if c:get_id() == 11 then count = count + 1 end
                end
            end
            card.joker_display_values.xmult = count > 0 and string.format('%.2f', 1.5 ^ count) or '1'
        end
    }

    -- BALLER: muestra mult acumulado
    JokerDisplay.Definitions['j_bnnt_baller'] = {
        text = {
            { text = '+' },
            { ref_table = 'card.joker_display_values', ref_value = 'bounces' }
        },
        text_config = { colour = G.C.MULT },
        calc_function = function(card)
            card.joker_display_values.bounces = bnnt_ball and bnnt_ball.bounces or 0
        end
    }

    -- WALLNUT: muestra usos restantes
    JokerDisplay.Definitions['j_bnnt_wallnut'] = {
        text = {
            { ref_table = 'card.joker_display_values', ref_value = 'label' }
        },
        text_config = { colour = G.C.GREEN },
        calc_function = function(card)
            local active = G.GAME and G.GAME.wallnut_active
            card.joker_display_values.label = active and 'Active' or 'Inactive'
        end
    }

end
-- ============================================
-- SELLO: WHATSAPP
-- ============================================

SMODS.Seal{
    key = 'whatsapp',
    atlas = 'WhatsappSeal',
    pos = {x = 0, y = 0},
    loc_txt = {
        name = "Whatsapp Seal",
        text = {
            "{X:mult,C:white} X1.1 {} Mult,",
            "{C:chips} X1.1 {} Chips,",
            "{C:money} +$1 {}",
            "{C:inactive}Credits: yahimod / Yorick"
        }
    },
    calculate = function(self, card, context)
        -- Contexto correcto para sellos: main_scoring al puntuar la carta
        if context.main_scoring and context.cardarea == G.play then
            ease_dollars(1)
            return {
                xmult = 1.1,
                xchips = 1.1,
                message = 'WhatsApp!',
                colour = G.C.GREEN
            }
        end
    end
}

-- ============================================
-- TAROT: LLAMADA ENTRANTE
-- ============================================

SMODS.Consumable{
    key = 'llamadaentrante',
    set = 'Tarot',
    atlas = 'Whatsapp',
    pos = {x = 0, y = 0},
    cost = 3,
    loc_txt = {
        name = 'Llamada Entrante',
        text = {
            'Apply a {C:attention}Whatsapp Seal{}',
            'to {C:attention}2{} cards in hand.'
        }
    },
    can_use = function(self, card)
        return G.hand and #G.hand.cards >= 2
    end,
    use = function(self, card, area, copier)
        -- Elegir 2 cartas al azar en la mano y aplicarles el sello Whatsapp
        local chosen = {}
        local hand_copy = {unpack(G.hand.cards)}
        for i = 1, 2 do
            local idx = math.random(#hand_copy)
            chosen[#chosen + 1] = hand_copy[idx]
            table.remove(hand_copy, idx)
        end
        for i, target in ipairs(chosen) do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15 * i,
                func = function()
                    target:set_seal('bnnt_whatsapp', true, true)
                    return true
                end
            }))
        end
    end
}

-- ============================================
-- JOKER: ESCANOR (DEV. DOG)
-- ============================================

SMODS.Joker{
    key = 'escanor',
    atlas = 'Perrito',
    pos = {x = 0, y = 0},
    rarity = 3,
    cost = 8,
    blueprint_compat = false,
    brainstorm_compat = false,
    loc_txt = {
        name = 'Escanor (Dev. Dog)',
        text = {
            'Creates a random {C:spectral}Spectral{}',
            'card when you enter a Blind.'
        }
    },
    config = {},
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                        local spectral = create_card('Spectral', G.consumeables, nil, nil, nil, nil, nil, nil)
                        spectral:add_to_deck()
                        G.consumeables:emplace(spectral)
                    end
                    return true
                end
            }))
            return {
                message = 'Woof!',
                colour = G.C.PURPLE
            }
        end
    end
}

-- ============================================
-- JOKER: EL CHICO QUE SE PARECE MUCHO A POMNI
-- ============================================

SMODS.Joker{
    key = 'pomni',
    atlas = 'ECQSPMAP',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    brainstorm_compat = false,
    eternal_compat = true,
    loc_txt = {
        name = 'El Chico que se parece mucho a Pomni',
        text = {
            'If your last hand was a',
            '{C:attention}Flush{}, saves you from',
            'losing. {C:attention}#1#{} use(s) left.',
            '{C:inactive}(No Blueprint or Brainstorm)'
        }
    },
    config = { extra = { last_hand = '', uses = 2 } },
    loc_vars = function(self, info_queue, card)
        local uses = 2
        if card and card.ability and card.ability.extra then
            uses = card.ability.extra.uses
        end
        return { vars = { uses } }
    end,
    calculate = function(self, card, context)
        -- Guardar el nombre de la ultima mano jugada que puntuo
        if context.joker_main and context.scoring_name then
            card.ability.extra.last_hand = context.scoring_name
        end
        -- Solo salva si la ultima mano fue un Flush y quedan usos
        if context.end_of_round and context.game_over == true then
            if card.ability.extra.last_hand == 'Flush'
            and card.ability.extra.uses > 0 then
                card.ability.extra.uses = card.ability.extra.uses - 1
                local uses_left = card.ability.extra.uses
                G.E_MANAGER:add_event(Event({
                    func = function()
                        attention_text({
                            text = 'Saved! (' .. uses_left .. ' left)',
                            scale = 0.85,
                            hold = 2.5,
                            colour = G.C.GREEN,
                            offset = {x = 0, y = -2.7},
                            major = card
                        })
                        return true
                    end
                }))
                if uses_left <= 0 then
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 2.0,
                        func = function()
                            attention_text({
                                text = 'ojala tenga el gta VI algun dia',
                                scale = 1.0,
                                hold = 1.5,
                                colour = G.C.RED,
                                offset = {x = 0, y = -2.5},
                                major = card
                            })
                            return true
                        end
                    }))
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 3.2,
                        func = function()
                            card:start_dissolve()
                            return true
                        end
                    }))
                end
                return { saved = true }
            end
        end
    end
}

-- ============================================
-- JOKER: JOKER?
-- ============================================

SMODS.Joker{
    key = 'jokerjk',
    atlas = 'JokerJK',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 5,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Joker?',
        text = {
            '{X:mult,C:white} X#{1}#{} Mult.',
            '{C:inactive}(Random 1-20 each hand)'
        }
    },
    config = { extra = { current_xmult = 1 } },
    loc_vars = function(self, info_queue, card)
        local val = 1
        if card and card.ability and card.ability.extra then
            val = card.ability.extra.current_xmult
        end
        return { vars = { val } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            -- Nuevo valor aleatorio cada vez que puntua
            local roll = math.random(1, 20)
            card.ability.extra.current_xmult = roll
            return {
                Xmult = roll,
                message = 'X' .. roll .. '!',
                colour = G.C.MULT
            }
        end
    end
}

-- ============================================
-- HOOK: MUSICA PVZ EN BOSS BLINDS
-- ============================================

local orig_blind_start = Blind.start
function Blind:start()
    orig_blind_start(self)
    -- Si es boss blind y hay zombie seal, elegir un track PvZ aleatorio
    if self.config and self.config.blind and self.config.blind.boss and bnnt_has_zombie_in_deck() then
        local tracks = {'bnnt_music_pvz1', 'bnnt_music_pvz2', 'bnnt_music_pvz3'}
        G.GAME.bnnt_pvz_track = tracks[math.random(#tracks)]
    else
        G.GAME.bnnt_pvz_track = nil
    end
end

local orig_blind_defeat = Blind.defeat
function Blind:defeat(manual)
    -- Limpiar track al terminar el blind para que vuelva la musica de Balatro
    G.GAME.bnnt_pvz_track = nil
    orig_blind_defeat(self, manual)
end


-- ============================================
-- JOKER: ATOM
-- ============================================

SMODS.Joker{
    key = 'atom',
    atlas = 'Atom',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Atom',
        text = {
            '{C:green}1 in 2{} chance to create',
            'a random {C:spectral}Spectral{} card',
            'when opening a Booster Pack.'
        }
    },
    config = {},
    calculate = function(self, card, context)
        if context.open_booster and not context.blueprint then
            if pseudorandom('atom_spectral') < 0.5 then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                            local spectral = create_card('Spectral', G.consumeables, nil, nil, nil, nil, nil, nil)
                            spectral:add_to_deck()
                            G.consumeables:emplace(spectral)
                        end
                        return true
                    end
                }))
                return {
                    message = 'Atomic!',
                    colour = G.C.PURPLE
                }
            end
        end
    end
}

-- ============================================
-- JOKER: GOLDEN JOKER
-- ============================================

SMODS.Joker{
    key = 'goldenjoker',
    atlas = 'GoldenJoker',
    pos = {x = 0, y = 0},
    rarity = 3,
    cost = 9,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Golden Joker',
        text = {
            'Each {C:attention}Gold Card{} in hand',
            'gives {X:mult,C:white} X1.5 {} Mult',
            'and {C:money}+$3{}.'
        }
    },
    config = {},
    calculate = function(self, card, context)
        if context.joker_main then
            local gold_count = 0
            if G.hand and G.hand.cards then
                for _, c in ipairs(G.hand.cards) do
                    if c.ability.name == 'Gold Card' then
                        gold_count = gold_count + 1
                    end
                end
            end
            if gold_count > 0 then
                -- Dar dinero
                ease_dollars(gold_count * 3)
                return {
                    Xmult = 1.5 ^ gold_count,
                    message = 'X' .. string.format('%.2f', 1.5 ^ gold_count) .. ' Mult!',
                    colour = G.C.MONEY
                }
            end
        end
    end
}

-- ============================================
-- JOKER: BALLER
-- ============================================

-- Estado global de la pelota
local bnnt_ball = {
    active = false,
    x = 400, y = 300,
    vx = 200, vy = 160,
    radius = 20,
    image = nil,
    bounces = 0
}

local function bnnt_load_ball_image()
    if bnnt_ball.image then return end
    local path = BNNT_MOD_PATH .. 'assets/1x/Ball.png'
    local ok, img = pcall(love.graphics.newImage, path)
    if ok and img then
        bnnt_ball.image = img
    end
end

SMODS.Joker{
    key = 'baller',
    atlas = 'Baller',
    pos = {x = 0, y = 0},
    rarity = 3,
    cost = 7,
    blueprint_compat = false,
    brainstorm_compat = false,
    eternal_compat = false,
    loc_txt = {
        name = 'Baller',
        text = {
            'A ball bounces on screen.',
            '{C:mult}+1{} Mult per bounce.',
            '{C:inactive}(Currently {C:mult}+#1#{}{C:inactive} Mult)'
        }
    },
    config = { extra = { bounces = 0 } },
    loc_vars = function(self, info_queue, card)
        local b = 0
        if card and card.ability and card.ability.extra then
            b = card.ability.extra.bounces
        end
        return { vars = { b } }
    end,
    add_to_deck = function(self, card, from_debuff)
        bnnt_load_ball_image()
        bnnt_ball.active = true
        local W = love.graphics.getWidth()
        local H = love.graphics.getHeight()
        bnnt_ball.x = W / 2
        bnnt_ball.y = H / 3
        bnnt_ball.vx = 200
        bnnt_ball.vy = 160
    end,
    remove_from_deck = function(self, card, from_debuff)
        -- Solo desactivar si no queda otro Baller
        local count = 0
        if G.jokers then
            for _, c in ipairs(G.jokers.cards) do
                if c ~= card and c.config.center.key == 'j_bnnt_baller' then
                    count = count + 1
                end
            end
        end
        if count == 0 then bnnt_ball.active = false end
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            card.ability.extra.bounces = bnnt_ball.bounces
            local total = card.ability.extra.bounces
            if total > 0 then
                return {
                    mult = total,
                    message = '+' .. total .. ' Mult',
                    colour = G.C.MULT
                }
            end
        end
    end
}

-- Fisica: hookear Game.update (el metodo que Balatro llama cada frame)
local orig_game_update = Game.update
function Game:update(dt)
    orig_game_update(self, dt)
    if not bnnt_ball.active then return end

    local W = love.graphics.getWidth()
    local H = love.graphics.getHeight()
    local r = bnnt_ball.radius

    bnnt_ball.x = bnnt_ball.x + bnnt_ball.vx * dt
    bnnt_ball.y = bnnt_ball.y + bnnt_ball.vy * dt

    if bnnt_ball.x - r < 0 then
        bnnt_ball.x = r
        bnnt_ball.vx = math.abs(bnnt_ball.vx)
        bnnt_ball.bounces = bnnt_ball.bounces + 1
    elseif bnnt_ball.x + r > W then
        bnnt_ball.x = W - r
        bnnt_ball.vx = -math.abs(bnnt_ball.vx)
        bnnt_ball.bounces = bnnt_ball.bounces + 1
    end

    if bnnt_ball.y - r < 0 then
        bnnt_ball.y = r
        bnnt_ball.vy = math.abs(bnnt_ball.vy)
        bnnt_ball.bounces = bnnt_ball.bounces + 1
    elseif bnnt_ball.y + r > H then
        bnnt_ball.y = H - r
        bnnt_ball.vy = -math.abs(bnnt_ball.vy)
        bnnt_ball.bounces = bnnt_ball.bounces + 1
    end
end

-- Render: hookear Game.draw para dibujar la pelota encima de toda la UI
local orig_game_draw = Game.draw
function Game:draw()
    orig_game_draw(self)
    if not bnnt_ball.active then return end

    love.graphics.push()
    love.graphics.origin()
    love.graphics.setColor(1, 1, 1, 1)

    if bnnt_ball.image then
        local iw = bnnt_ball.image:getWidth()
        local ih = bnnt_ball.image:getHeight()
        local scale = (bnnt_ball.radius * 2) / math.max(iw, ih)
        love.graphics.draw(
            bnnt_ball.image,
            math.floor(bnnt_ball.x),
            math.floor(bnnt_ball.y),
            0, scale, scale,
            iw / 2, ih / 2
        )
    else
        -- Fallback: balon amarillo si Ball.png no carga
        love.graphics.setColor(0.9, 0.1, 0.1, 1)
        love.graphics.circle('fill', bnnt_ball.x, bnnt_ball.y, bnnt_ball.radius)
        love.graphics.setColor(1, 0.4, 0.4, 0.8)
        love.graphics.setLineWidth(3)
        love.graphics.circle('line', bnnt_ball.x, bnnt_ball.y, bnnt_ball.radius)
    end

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.pop()
end


-- ============================================
-- JOKER: JACK-IE CHAN
-- ============================================

SMODS.Joker{
    key = 'jackiechan',
    atlas = 'JackieChan',
    pos = {x = 0, y = 0},
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    brainstorm_compat = true,
    loc_txt = {
        name = 'Jack-ie Chan',
        text = {
            '{X:mult,C:white} X1.5 {} Mult per',
            'scored {C:attention}Jack{}.',
            '{C:inactive}(Currently {X:mult,C:white} X#1# {})'
        }
    },
    config = {},
    loc_vars = function(self, info_queue, card)
        -- Contar Jacks en la mano jugada actual para el tooltip
        local count = 0
        if G.play and G.play.cards then
            for _, c in ipairs(G.play.cards) do
                if c:get_id() == 11 then count = count + 1 end
            end
        end
        local xmult = count > 0 and string.format('%.2f', 1.5 ^ count) or '1'
        return { vars = { xmult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            -- Contar Jacks en las cartas puntuadas
            local jack_count = 0
            if context.scoring_hand then
                for _, c in ipairs(context.scoring_hand) do
                    if c:get_id() == 11 then
                        jack_count = jack_count + 1
                    end
                end
            end
            if jack_count > 0 then
                local total_xmult = 1.5 ^ jack_count
                return {
                    Xmult = total_xmult,
                    message = 'X' .. string.format('%.2f', total_xmult) .. '!',
                    colour = G.C.MULT
                }
            end
        end
    end
}

-----------------------------------------------
---------------MOD CODE END--------------------