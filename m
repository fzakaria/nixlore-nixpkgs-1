From: "kylelovestoad" <kylelovestoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse_m908: fix pname, remove uncessary &&, other cleanup
Date: Sat, 27 Jul 2024 01:56:10 +0000
Message-ID: <330275.c2253705637@nixpkgs.nixlore.dev>
In-Reply-To: <330275@nixpkgs.nixlore.dev>
References: <330275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330275#issuecomment-2253705637
X-GitHub-Login: kylelovestoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this is much better! I originally just used && since the makefile and PKGBUILD on the AUR does it this way. As for the pname issue I must have just accidentally used name instead
