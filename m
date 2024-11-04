From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 04 Nov 2024 22:41:51 +0000
Message-ID: <351928.c2455849803@nixpkgs.nixlore.dev>
In-Reply-To: <351928@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#issuecomment-2455849803
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on my Plasma 6 nvidia system, and native games behave properly again.  (Tested Valheim, RimWorld, and Project Zomboid.)  It is also possible to use nested gamescope (by changing the Steam game command to something like `gamescope -e -W 2560 -H 1440 -f --mangoapp -- %command%`) with this branch, while it crashes on `nixos-unstable`.
