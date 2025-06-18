From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Wed, 18 Jun 2025 14:26:04 +0000
Message-ID: <359191.c2984440805@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2984440805
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should ban inheriting all attributes from `meta` without aid from CI. Otherwise it would just cause lot of toil, review cycles, and discord.

Fair point

> we could have mkDerivation add a `__dontInheritMe` to `meta` which is disallowed when `config.checkMeta=True`. To avoid the maintenance burden and verbosity of `inherit (parent.meta) ...;` we could also introduce a `inheritSafeMeta` derivation attribute.

Sounds like a reasonable approach
