From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 26 Mar 2025 19:00:33 +0000
Message-ID: <359680.c2755474113@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2755474113
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The NvEnc issues. 

Could you make a new issue for this, please? I’ll probably take a look at it later, I use NVidia too and even tho software encoding works fine for me having hardware encoding would be nice.

> I tried adding ~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command% to SteamVR's launch settings as suggested in https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2211817879 but then SteamVR just ends up crashing every time the headset connects.

This issue originally was completely unrelated to NVidia or nvenc, it was related to SteamVR always crashing with alvr if you used the `…vrmonitor.sh %command%` launch args (which are mandatory, otherwise you get a black screen on headset (even tho the steamvr preview window shows image)). This problem has since been fixed.
