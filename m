From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Fri, 06 Jun 2025 07:23:17 +0000
Message-ID: <413822.c2948343326@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2948343326
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use btrfs and failed to build `nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild` but with #410844 patch `nix build .#otb --rebuild` builds.
