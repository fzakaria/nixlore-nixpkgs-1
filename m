From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 04:30:14 +0000
Message-ID: <411023.rc2141691834@nixpkgs.nixlore.dev>
In-Reply-To: <411023.rc2141686196@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.rc2141686196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141691834
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  lib,
> +  stdenv,
> +  luajit,
> +  luapkgs ? luajit.pkgs,
> +  pandoc,
> +  fennel-ls,
> +  fetchFromSourcehut,
> +  ...

Ok.

So it took 4 retries to get it to work without the `...`

Why?

No idea. Some weird caching thing I guess.

But it works now. LGTM I guess.
