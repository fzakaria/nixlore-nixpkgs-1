From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: use archive.org link to reproduce even when pruned
Date: Wed, 12 Feb 2025 15:39:40 +0000
Message-ID: <381446.c2654093497@nixpkgs.nixlore.dev>
In-Reply-To: <381446@nixpkgs.nixlore.dev>
References: <381446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381446#issuecomment-2654093497
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b-rodrigues:
I think we have multiple goals here.

On the one hand, we would like to know when to update packages, which is a challenge for all our packages. For this we could use tools like @r-ryantm, repology, github's atom feeds, etc.

On the other hand, we strive to make packages reproducible, such that one might still be able to build any given nix derivation later as well. This has advantages like allowing people to stay on a (stable) nixpkgs pin without having their packages break any day.
