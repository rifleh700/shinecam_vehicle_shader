
float4 gMaterialDiffuse			< string materialState="Diffuse"; >;
float gMaterialSpecPower		< string materialState="Power"; >;
float4 gTextureFactor			< string renderState="TextureFactor"; >;

static float4 FACTOR = 0.02;
static float4 FACTOR_TRANSPARENT = 0.06;
static float4 FACTOR_MATTE = 0.0;

static bool IS_TRANSPARENT = gMaterialDiffuse[3] < 1.0;
static bool IS_MATTE = gMaterialSpecPower <= 10.0;

texture EnvTexture;

technique vehicle {
	pass P0 {

		Texture[1] = EnvTexture;
		TextureFactor =
			(IS_MATTE ? FACTOR_MATTE :
				(IS_TRANSPARENT ? FACTOR_TRANSPARENT : FACTOR));

		// 0x5D9900
		// void CCustomCarEnvMapPipeline::CustomPipeRenderCB
		// 0x5D9B54 (EnvCam)

		ColorOp[1] = MultiplyAdd;
		ColorArg0[1] = Current;
		ColorArg1[1] = Texture;
		ColorArg2[1] = TFactor;

		AlphaOp[1] = SelectArg2;
		AlphaArg1[1] = Texture;
		AlphaArg2[1] = Current;
		TexCoordIndex[1] = 1 | CameraSpaceNormal;
		TextureTransformFlags[1] = Projected | Count3;

		ColorOp[2] = Disable;

	}
}

technique fallback {
	pass P0 {
	}
}