From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Mon, 05 Feb 2024 17:12:34 +0000
Message-ID: <285652.rc1478599252@nixpkgs.nixlore.dev>
In-Reply-To: <285652.rc1476693297@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.rc1476693297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1478599252
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/res/default.nix b/pkgs/development/ocaml-modules/res/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "res";
> +  version = "5.0.1";
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  src = fetchFromGitHub {

Sure, sounds good -- I'll use `fetchurl` instead here.
