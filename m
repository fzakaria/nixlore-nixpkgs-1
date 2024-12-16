From: "thelissimus" <thelissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubical-mini: init at nightly-20241214
Date: Mon, 16 Dec 2024 10:30:29 +0000
Message-ID: <365340.rc1886567173@nixpkgs.nixlore.dev>
In-Reply-To: <365340.rc1885920824@nixpkgs.nixlore.dev>
References: <365340@nixpkgs.nixlore.dev> <365340.rc1885920824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365340#discussion_r1886567173
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  ghc,
> +  cabal-install,
> +}:
> +
> +mkDerivation rec {
> +  pname = "cubical-mini";
> +  version = "nightly-20241214";

Yes, but then it will only build on Linux, not MacOS. See: https://github.com/cmcmA20/cubical-mini/pull/63
