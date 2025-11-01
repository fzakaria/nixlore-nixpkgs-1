From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Sat, 01 Nov 2025 12:45:04 +0000
Message-ID: <413039.c3476348705@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-3476348705
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be really cool to have this, at least as an `boot.loader.limine.secureBoot.useUki` option.

Last week I installed secure boot on my PC using Limine instead of Lanzaboote and noticed the UKI thing was missing.

I definitely agree with Val, as someone with a 2GiB /boot partition with automatic garbage collector I don’t mind the extra UKI size at all and that is for me an entirely acceptable cost.
