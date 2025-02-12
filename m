From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: use archive.org link to reproduce even when pruned
Date: Wed, 12 Feb 2025 15:42:00 +0000
Message-ID: <381446.c2654100822@nixpkgs.nixlore.dev>
In-Reply-To: <381446@nixpkgs.nixlore.dev>
References: <381446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381446#issuecomment-2654100822
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, we strive to make packages reproducible, such that one might still be able to build any given nix derivation later as well. This has advantages like allowing people to stay on a (stable) nixpkgs pin without having their packages break any day.

I see, simply pinning a revision of nixpkgs would not be enough here, as the same url would then point to a new package version. Got it!
