From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfsTools: 4.6.1 -> 4.7.2
Date: Sun, 29 Jun 2025 23:22:17 +0000
Message-ID: <415303.r2969581404@nixpkgs.nixlore.dev>
In-Reply-To: <415303@nixpkgs.nixlore.dev>
References: <415303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415303#pullrequestreview-2969581404
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A quick grep of nixpkgs does not show any dependency on that flag.

However it might be worthwhile to compare Nix ISOs built before and after this change, since (I believe) squashfs is used to build the image

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
