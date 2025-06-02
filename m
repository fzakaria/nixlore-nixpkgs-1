From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-contract: 2.3.2 -> 2.4.0
Date: Mon, 02 Jun 2025 13:25:56 +0000
Message-ID: <406278.c2930719212@nixpkgs.nixlore.dev>
In-Reply-To: <406278@nixpkgs.nixlore.dev>
References: <406278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406278#issuecomment-2930719212
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the README of this project netbox 4.3 is required, so this won't work!
Unfortunately I oversaw the review request and just got pinged today.

It's common for netbox plugins to only work with a specific version of netbox, same as for:
- https://github.com/NixOS/nixpkgs/pull/404982
- https://github.com/NixOS/nixpkgs/pull/408776
- https://github.com/NixOS/nixpkgs/pull/411383
- https://github.com/NixOS/nixpkgs/pull/412588
- https://github.com/NixOS/nixpkgs/pull/413224
- https://github.com/NixOS/nixpkgs/pull/413560
- https://github.com/NixOS/nixpkgs/pull/413944

We need to wait until this has been merged:
- https://github.com/NixOS/nixpkgs/pull/405880
