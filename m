From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 15:09:39 +0000
Message-ID: <407920.c2956085156@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2956085156
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: right, this doesn't even rebuild most extensions.

OK yeah rebuilt a bunch of things with `postgresql.withPackages` instead of `postgresql` to see if theyr build-systems fail (this is e.g. relevant when building these outside of Nix with a nixpkgs-supplied postgresql and it looks good.

@wolfgangwalther feel free to apply my suggestion if you agree and merge.
