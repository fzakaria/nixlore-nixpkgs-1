From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 14:59:21 +0000
Message-ID: <269758.rc1405132675@nixpkgs.nixlore.dev>
In-Reply-To: <269758.rc1405128686@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.rc1405128686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405132675
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbgcode/default.nix b/pkgs/development/libraries/libbgcode/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, heatshrink
> +, zlib
> +, boost
> +, catch2
> +}:
> +
> +let
> +  src = fetchFromGitHub {

heatshrink leftovers, fixed
