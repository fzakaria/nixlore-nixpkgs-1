From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tree-sitter: enable tests
Date: Wed, 29 Jan 2025 15:24:38 +0000
Message-ID: <377525.rc1934095528@nixpkgs.nixlore.dev>
In-Reply-To: <377525.patch.c31e83ecd21c@nixpkgs.nixlore.dev>
References: <377525@nixpkgs.nixlore.dev> <377525.patch.c31e83ecd21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377525#discussion_r1934095528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -13,26 +13,25 @@
> [...]
> -buildPythonPackage rec {
> +let
> +  version = "0.24.0";
> +in
> +buildPythonPackage {
>    pname = "tree-sitter";
> -  version = "0.23.2";
> +  inherit version;

Any reason to change this ?
