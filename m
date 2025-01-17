From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: doesn't launch on Asahi Linux due to libgbm
Date: Fri, 17 Jan 2025 01:46:07 +0000
Message-ID: <374408.c2597261521@nixpkgs.nixlore.dev>
In-Reply-To: <374408@nixpkgs.nixlore.dev>
References: <374408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374408#issuecomment-2597261521
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I just looked, and it seems like Niri had the same change from `mesa -> libgbm`. Someone in the issue in the Hyprland repo above also mentioned Niri was failing to start. It seems reasonable to assume that this change generally breaks compositors for some nonstandard hardware like Asahi. I do not use Niri myself so I don't know if it's actually broken or not but I assume it is. I can test later. @IogaMaster @foo-dogsquared @sodiboo @getchoo should we revert this in Niri too?
