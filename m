From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Sun, 05 Nov 2023 13:35:57 +0000
Message-ID: <265651.c1793739737@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1793739737
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes!

Result of `nixpkgs-review pr 265651` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- collectd
- glasgow
- glasgow.dist
- libfx2 (python311Packages.fx2)
- libfx2.dist (python311Packages.fx2.dist)
- libsigrok
- pulseview
- python310Packages.fx2
- python310Packages.fx2.dist
- python310Packages.sigrok
- python311Packages.sigrok
- sigrok-cli
- sigrok-firmware-fx2lafw

  1 package built:

- sdcc
