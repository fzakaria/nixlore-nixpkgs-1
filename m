From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Tue, 18 Jun 2024 01:31:47 +0000
Message-ID: <320649.rc1643609473@nixpkgs.nixlore.dev>
In-Reply-To: <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1643609473
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1,21 +1,21 @@
> [...]
> +, llvmPackages_14
> +, moreutils
> +, protobuf
> +, python3Packages
> +, stdenv
> +, vscode-utils
> +, zlib
> +,

This formatting is wrong:
```suggestion
{ autoPatchelfHook
, callPackage
, config
, fetchurl
, jdk
, jq
, lib
, llvmPackages
, llvmPackages_14
, moreutils
, protobuf
, python3Packages
, stdenv
, vscode-utils
, zlib
,
```

Certify you have used [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt) as formatter. It's only available in `unstable`.
