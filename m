From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Wed, 04 Sep 2024 00:18:14 +0000
Message-ID: <278925.c2327667073@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2327667073
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now the only "non-conforming" packages are xapian-lite and cedille.
However Cedille is broken:

> # Broken due to Agda update.  See
> # https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881107449.
>
