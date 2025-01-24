From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc-arm-embedded-13
Date: Fri, 24 Jan 2025 14:31:58 +0000
Message-ID: <363902.c2612670614@nixpkgs.nixlore.dev>
In-Reply-To: <363902@nixpkgs.nixlore.dev>
References: <363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363902#issuecomment-2612670614
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need it as a system package, because that's on a fixed path (`/run/current-system/sw/bin/arm-none-eabi-gcc`). When used as an ad-hoc package, the path is under a hash in Nix store. I need it for a project which handles downloading its own build tools. Those build tools don't work for me on Nix OS, so I put symlinks there instead, pointing to my system binaries. Not sure there's a better way to do it, besides the point in this issue...
