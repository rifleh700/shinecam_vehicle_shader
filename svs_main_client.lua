local ENV_TEXTURE = dxCreateTexture("env.tga")
local VEHICLE_SHADER = dxCreateShader("shinecam.fx", 0, 0, false, "vehicle")
dxSetShaderValue(VEHICLE_SHADER, "EnvTexture", ENV_TEXTURE)

local TEXTURES = {
	"vehiclegrunge256",
	"vehiclegeneric256",
	"vehicleshatter128",
	"vehiclelights128",

	"*body128*",
	"*body256*",
	"*256body*",
	"*128body*",

	"at400_92_256",
	"andromeda92body",
	"andromeda92wing",
	"beagle256",
	"camper1",
	"combinetexpage128",
	"dodo92body8bit256",
	"landstal92wood",
	"leviathnbody8bit256",
	"remington?body",
	"slamvan8bit256*",
	"stunt256",
	"wayfarerbody8bit128"
}

for i, texture in ipairs(TEXTURES) do
	engineApplyShaderToWorldTexture(VEHICLE_SHADER, texture, vehicle)
end
