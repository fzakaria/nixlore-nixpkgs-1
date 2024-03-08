From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Fri, 08 Mar 2024 23:49:35 +0000
Message-ID: <292043.rc1518417422@nixpkgs.nixlore.dev>
In-Reply-To: <292043.patch.49bccc2da042@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.patch.49bccc2da042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1518417422
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -7,7 +7,7 @@ let
>      if packages.stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion packages.stdenv.cc.cc) "16"
>        then overrideCC packages.llvmPackages_15.stdenv (packages.llvmPackages_15.stdenv.cc.override {
>          inherit (packages.llvmPackages) libcxx;
> -        extraPackages = [ packages.llvmPackages.libcxxabi ];
> +        extraPackages = [ ];

```suggestion
```
