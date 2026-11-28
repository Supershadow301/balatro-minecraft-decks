--- STEAMODDED HEADER
--- MOD_NAME: Minecraft Full Deck - Metals Edition
--- MOD_ID: MC_deck_metal
--- PREFIX: MC_metal
--- MOD_AUTHOR: [Supershadow30]
--- MOD_DESCRIPTION: Another take on a Minecraft Balatro decks. Metals Edition - Suits: Netherite, Copper, Iron and Gold.
--- LOADER_VERSION_GEQ: 1.0.0
--- VERSION: 1.0.2
--- BADGE_COLOR: d8d8d8

local atlas_key = 'MC_metal_atlas' -- Format: PREFIX_KEY
-- See end of file for notes
local atlas_path = 'MC_metal.png' -- Filename for the image in the asset folder
local atlas_path_hc = 'MC_metal.png' -- Filename for the high-contrast version of the texture, if existing

local suits = {"spades", "hearts", "clubs", "diamonds"} -- Which suits to replace
local ranks = {"2", "3", "4", "5", "6", "7", "8", "9", "10", "Jack", "Queen", "King", "Ace"} -- Which ranks to replace
local display_ranks = {"Jack", "Queen", "King", "Ace"} -- Which ranks are show on the selection screen

local description = 'Minecraft - Metals Edition' -- English-language description, also used as default
local colour = {'e97950', 'd8d8d8', 'f2dc13', '5a575a'} -- Replacement colours for the suits

-----------------------------------------------------------
-- You should only need to change things above this line --
-----------------------------------------------------------

-- Registers the mod icon
SMODS.Atlas { -- modicon
  key = 'modicon',
  px = 32,
  py = 32,
  path = 'modicon_metal.png'
}

-- Registers the basic deck
SMODS.Atlas{  
    key = atlas_key..'_lc',
    px = 71,
    py = 95,
    path = atlas_path,
    prefix_config = {key = false}, -- See end of file for notes
}

-- Registers the HC deck
if atlas_path_hc then
    SMODS.Atlas{  
        key = atlas_key..'_hc',
        px = 71,
        py = 95,
        path = atlas_path_hc,
        prefix_config = {key = false}, -- See end of file for notes
    }
end

for _, suit in ipairs(suits) do
    SMODS.DeckSkin{
        key = suit.."_skin",
        suit = suit:gsub("^%l", string.upper),
        ranks = ranks,
        lc_atlas = atlas_key..'_lc',
        hc_atlas = (atlas_path_hc and atlas_key..'_hc') or atlas_key..'_lc',
        loc_txt = {
            ['en-us'] = description
        },
        posStyle = 'deck'
    }
end

-- Notes:

-- The current version of Steamodded has a bug with prefixes in mods including `DeckSkin`s.
-- By manually including the prefix in the atlas' key, this should keep the mod functional
-- even after this bug is fixed.
