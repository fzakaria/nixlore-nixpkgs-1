From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Wed, 13 Dec 2023 16:44:58 +0000
Message-ID: <273810.c1854310956@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#issuecomment-1854310956
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You need to use `wine64Packages.stagingFull` since Roblox is 64 bit.
> 
> Note that currently the derivation is using `wineWowPackages.staging`, which has both 32 bit and 64 bit support, whereas `wine64Packages.stagingFull` only supports 64 bit. The former should still work since it supports both architectures. Roblox's 64 bit migration was only relatively recent and maybe some of its older release channels, or certain components in it still depend on 32 bit stuff, so having a 64 bit only wine install might cause some issues.

Yeah, but if it works with 64 bit only, it should4 bits.
