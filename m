From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 1.9.0 -> 1.11.0 + replace relative paths from source with nix store dir
Date: Fri, 09 Aug 2024 10:42:59 +0000
Message-ID: <331029.r2229901965@nixpkgs.nixlore.dev>
In-Reply-To: <331029@nixpkgs.nixlore.dev>
References: <331029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331029#pullrequestreview-2229901965
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM, thanks!

I don't have any opinion one way or the other on whether `alembic.ini` should be at the root of the package vs. `/config`. Doing a quick search of nixpkgs for `$out/config` does not reveal many packages using that as a convention. So I don't think it's necessary to put `alembic.ini` under that path.

Reviewed-by: anoadragon453 <anoadragon453@users.noreply.github.com>
