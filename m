From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sat, 23 Nov 2024 15:58:34 +0000
Message-ID: <308097.c2495522286@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2495522286
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't get it to work. The headset and SteamVR both appear connected. I can see the VR image output on the laptop screen and it moves with the movement on the headset, it all appears to be working on that side, but inside the headset it's just plain black. The rendering sppears smooth. I tried adding `~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command%` to SteamVR's launch settings as @NovaViper suggested but that just resulted in SteamVR crashing and saying that "some files are missing".
> 
> Any suggestions?
> 
> Quest 2, AMD Ryzen 7 8845HS laptop, no dedicated GPU

I have the exact same problem here!!
Updating the kernel from 6.11.6 to 6.11.7 (and .8?) (plus updating to get the fhsenv fix from K900) had initially fixed it, but then after a NixOS update it broke again.

Once you connect your headset to SteamVR, does it crash?

We’ve been talking about this on the NixOS gaming room in the NixOS Matrix space, but until now I was the only one having this issue. Maybe you’d be interested in joining?
