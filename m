From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwtinfo: init at 0.4.4
Date: Tue, 27 Aug 2024 13:29:35 +0000
Message-ID: <337694.rc1732856638@nixpkgs.nixlore.dev>
In-Reply-To: <337694.patch.2cb06bdea227@nixpkgs.nixlore.dev>
References: <337694@nixpkgs.nixlore.dev> <337694.patch.2cb06bdea227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337694#discussion_r1732856638
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwtinfo/package.nix b/pkgs/by-name/jw/jwtinfo/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +let
> +  pname = "jwtinfo";
> +  version = "0.4.4";
> +in

Nit: just use `rec`. There's literally nothing wrong with it in a context of a simple derivation.
