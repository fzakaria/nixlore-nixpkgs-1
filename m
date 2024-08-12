From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Mon, 12 Aug 2024 20:16:38 +0000
Message-ID: <302761.rc1714319341@nixpkgs.nixlore.dev>
In-Reply-To: <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev> <302761.patch.fd77255de410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#discussion_r1714319341
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakoune-lsp/package.nix b/pkgs/by-name/ka/kakoune-lsp/package.nix
> @@ -1,34 +1,37 @@
> [...]
> +, substituteAll, perl
> +, stdenv, CoreServices, Security, SystemConfiguration
> +}:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "kakoune-lsp";
> -  version = "16.0.0";
> +  version = "17.0.1";

```suggestion
  version = "17.1.1";
```
