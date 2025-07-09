From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.go-camo: handleTest -> runTest, go-camo: link nixos test
Date: Wed, 09 Jul 2025 12:49:52 +0000
Message-ID: <423699.rc2194954715@nixpkgs.nixlore.dev>
In-Reply-To: <423699.patch.ffbaf47a7284@nixpkgs.nixlore.dev>
References: <423699@nixpkgs.nixlore.dev> <423699.patch.ffbaf47a7284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423699#discussion_r2194954715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/go-camo.nix b/nixos/tests/go-camo.nix
> @@ -1,36 +1,32 @@
> [...]
> -with import ../lib/testing-python.nix { inherit system pkgs; };
> -
> +{ runTest }:
>  {
>    gocamo_file_key =
>      let
>        key_val = "12345678";
>      in

We can completely inline this
