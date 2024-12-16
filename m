From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Mon, 16 Dec 2024 12:35:09 +0000
Message-ID: <359680.c2545514003@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2545514003
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding ~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command% to SteamVR's launch settings as suggested in [this comment](https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2211817879) but then SteamVR just ends up crashing every time the headset connects.

I have the same issue here. Been talking for a while in the nixos gaming Matrix channel, but haven’t been able to fix this.

Related to https://github.com/alvr-org/ALVR/issues/2476. Back then a kernel update had fixed it, but then after a few days and a flake update it broke again.
