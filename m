From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Sat, 11 May 2024 08:17:12 +0000
Message-ID: <308801.c2105630166@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2105630166
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  MIPS definitely has actual users (one use case I think is NixOS on a router, but I don't really know) and I'm pretty sure armv7 does too, although that might be armv7l and it wouldn't surprise me if most of those systems were cross-compiled.

I run nixos on my armv7 router :) though I will admit I cross compile to it, as just doing an eval on it is too expensive.

I guess it's important to narrow down the focus to the list of users that run on the platforms listed above that _don't_ cross compile their systems, since users that do cross-compile would be fine. While I would personally be surprised if users were doing native builds on many of those platforms listed above, I don't have much knowledge outside of the arm and x86 space and I definitely don't want to make any arbitrary limits on the platforms nixos can be built from.
