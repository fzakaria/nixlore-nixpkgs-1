From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.steam.extraCompatPackages not propagating STEAM_EXTRA_COMPAT_TOOLS_PATHS
Date: Mon, 25 Mar 2024 20:36:24 +0000
Message-ID: <298919.c2018870063@nixpkgs.nixlore.dev>
In-Reply-To: <298919@nixpkgs.nixlore.dev>
References: <298919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298919#issuecomment-2018870063
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I think I found it. This seems to happen when `programs.steam.extest.enable` is enabled.

I guess this is overwriting? https://github.com/NixOS/nixpkgs/blob/d9171cf69066599d8fa2a7d55f6e3b4f8958678e/nixos/modules/programs/steam.nix#L62-L64
