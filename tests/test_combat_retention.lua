package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow"); M.install(); M.class="HUNTER"; M.pet={name="Fang",family="Wolf"}
M.loadAddon(".","BeastMode"); local BM=KennyBeastMode; M.fire("PLAYER_LOGIN")
local function start() M.combat=true; M.fire("PLAYER_REGEN_DISABLED"); BM.OnPetAbility(17253); M.advance(0.3) end
local function finish() M.combat=false; M.fire("PLAYER_REGEN_ENABLED") end
start(); finish(); start(); finish(); M.advance(5)
local count=#(BM.DB().history or {})
M.check(count==2, "rapid re-pull preserves two fights (history="..count..")")
BM.ResetSession(); start(); finish(); BM.ResetSession(); M.advance(5)
M.check(BM.Session().fights==0 and BM.lastFight==nil, "session reset cannot be repopulated by old callback (fights="..BM.Session().fights..")")
local r=BM.ReadMeter({totalAmount=100,combatSpells={{spellID=6603,totalAmount=100,creatureName="Unrecognized Guardian"}}},{Fang=true})
M.check(r.hawk==0 and r.hawkSplit==false,"unknown guardian is not Hawk (reported "..r.hawk..")")
-- An old, missing, or ambiguous session ID cannot supply the current fight.
M.fire("PLAYER_REGEN_DISABLED")
local previous = M.meterID or 7
M.fire("DAMAGE_METER_COMBAT_SESSION_UPDATED", 0, previous)
M.check(BM.MeterSource("damage") == nil, "old session refused")
M.meterID = previous + 1
M.check(BM.MeterSource("damage") == nil, "unobserved session refused")
M.fire("DAMAGE_METER_COMBAT_SESSION_UPDATED", 0, M.meterID)
M.check(BM.MeterSource("damage") ~= nil, "observed new session is readable by ID")
M.fire("DAMAGE_METER_COMBAT_SESSION_UPDATED", 0, M.meterID + 1)
M.check(BM.MeterSource("damage") == nil, "multiple possible session IDs refused")
M.fire("DAMAGE_METER_RESET")
M.check(BM.MeterSource("damage") == nil, "reset invalidates attribution")
M.done("BeastMode regressions")
