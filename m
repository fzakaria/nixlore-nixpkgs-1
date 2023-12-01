From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Fri, 01 Dec 2023 15:46:17 +0000
Message-ID: <270457.rc1412268428@nixpkgs.nixlore.dev>
In-Reply-To: <270457.patch.6e7748737438@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev> <270457.patch.6e7748737438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#discussion_r1412268428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -29,20 +29,20 @@ let
>  in
>  buildPythonPackage rec {
>    pname = "cryptography";
> -  version = "41.0.3"; # Also update the hash in vectors.nix
> +  version = "41.0.7"; # Also update the hash in vectors.nix

I think there is a PR bumping this on staging, so mind the merge conflcit.
