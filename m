From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Tue, 26 Mar 2024 22:23:51 +0000
Message-ID: <297434.rc1540182962@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.45b9a98849ac@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.45b9a98849ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1540182962
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,26 +1,39 @@
> [...]
> +, libxcb
> +, makeBinaryWrapper
> +, ncurses }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ly";
> -  version = "0.6.0";
> +  version = "unstable-2023-09-10";

```suggestion
  version = "0.6.0-unstable-2023-09-10";
```
