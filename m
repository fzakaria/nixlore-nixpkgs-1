From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 17 Feb 2025 20:06:02 +0000
Message-ID: <351647.c2663990197@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2663990197
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.0.7 now appears to work fine with the Deco LW.

> There are some fonts / assets? missing on the config and pen page though.

@damiankorcz  Did this happen with the previous 4.x.x drivers?

There are no new files like fonts in the 4.0.7 driver. There's also no specific file for Deco LW, but possibly it uses one of the other Decos, here's the full list of all the model files:

model files
- ACK05.json
- Artist2215.json
- ArtistPro24.json
- BPG0410L-C.json
- BPG0610L-C.json
- BPG1010L-C.json
- BPH1502B.json
- BPU0908_PH2.json
- CDA1601M-A.json
- CDM1205W-A.json
- Dec1013.json
- Deco01V2.json
- Deco640.json
- DecoMW.json
- DecoMini4.json
- DecoMini7.json
- DecoMini7V2.json
- DecoProM.json
- DecoProMW.json
- DecoProS.json
- DecoProSW.json
- DecoV2.json
- EDN1616U-A.json
- G430.json
- G640.json
- G640S.json
- LDN1302F-A.json
- LDN1816U.json
- LDN2215Q-A.json
- LPH1015F.json
- LPH1315F.json
- LPH1416F-A.json
- LPH1505F.json
- LPH1515F.json
- LPU1215.json
- LPU1505F.json
- LPU1505G.json
- LPU1506U.json
- LPU2210F-A.json
- LPU2410F-A.json
- P126K1W.json
- P1315Pro8K1W.json
- P24RPro20K2W.json
- Star03.json
- StarG960.json
- pen0.json
- pen10.json
- pen101.json
- pen102.json
- pen103.json
- pen104.json
- pen105.json
- pen3.json
- pen4.json
- pen8.json
- pen9.json

And in 3.4.9 this is probably in `resource.rcc` which is a qt binary resource file, I tried to inspect it but turned out it's not so straightforward.

If you have the time, could you try the drivers on another linux distro or maybe on windows?
