From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: set `ELECTRON_OZONE_PLATFORM_HINT` to x11
Date: Wed, 11 Jun 2025 22:23:21 +0000
Message-ID: <415889.c2964440490@nixpkgs.nixlore.dev>
In-Reply-To: <415889@nixpkgs.nixlore.dev>
References: <415889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415889#issuecomment-2964440490
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini Unfortunately the above does not work for me, this may be a nvidia specific issue?
For context i am running an RTX 40 series under hyprland, i think there is something very funky going on with the electron version miru uses, this PR is more of a work around than an actual "fix".

https://github.com/ThaUnknown/miru/issues/305
https://github.com/ThaUnknown/miru/issues/436

The only way i am able to get miru to launch it's GUI is by either unsetting `ELECTRON_OZONE_PLATFORM_HINT` or setting it to `x11`
