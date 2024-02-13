From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Tue, 13 Feb 2024 12:16:58 +0000
Message-ID: <265651.c1941387173@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1941387173
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @carlossless, thanks for reminding me.
Updated to sdcc 4.4.0.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built:

- collectd
- glasgow
- glasgow.dist
- libfx2 (python311Packages.fx2)
- libfx2.dist (python311Packages.fx2.dist)
- libsigrok
- pulseview
- python311Packages.sigrok
- python312Packages.fx2
- python312Packages.fx2.dist
- python312Packages.sigrok
- sdcc
- sdcc.doc
- sdcc.man
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview
