From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Sun, 27 Apr 2025 08:47:18 +0000
Message-ID: <279893.c2833332134@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-2833332134
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still experiencing this issue in VRChat (438100) after #379633 - the value of `$TZ` appears to be correct when checked via starting the game with `env PRESSURE_VESSEL_SHELL=instead %command%` and running `echo $TZ`, but the game uses UTC time. Setting the launch command to `env --unset=TZ %command%` works around the issue.
