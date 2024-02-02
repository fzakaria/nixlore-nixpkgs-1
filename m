From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Fri, 02 Feb 2024 20:24:11 +0000
Message-ID: <285652.rc1476693297@nixpkgs.nixlore.dev>
In-Reply-To: <285652.patch.706ecf9f4020@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.patch.706ecf9f4020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1476693297
X-GitHub-Login: vbgl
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

You may want to get the source from there instead: https://github.com/mmottl/res/releases/download/5.0.1/res-5.0.1.tbz
