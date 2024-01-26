From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: 2.8 -> 2.8.1
Date: Fri, 26 Jan 2024 23:29:37 +0000
Message-ID: <283733.rc1468235956@nixpkgs.nixlore.dev>
In-Reply-To: <283733.patch.3d745e6ce993@nixpkgs.nixlore.dev>
References: <283733@nixpkgs.nixlore.dev> <283733.patch.3d745e6ce993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283733#discussion_r1468235956
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -16,17 +16,17 @@
> [...]
>  let
> -  version = "2.8";
> +  version = "2.8.1";
>    craftos2-lua = fetchFromGitHub {
>      owner = "MCJack123";
>      repo = "craftos2-lua";
> -    rev = "v${version}";
> +    rev = "v2.8";

Any reason we can't use 2.8.1 release?
https://github.com/MCJack123/craftos2-lua/releases/tag/v2.8.1
