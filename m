From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Thu, 12 Jun 2025 06:20:23 +0000
Message-ID: <411809.rc2141804859@nixpkgs.nixlore.dev>
In-Reply-To: <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev> <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#discussion_r2141804859
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -7,20 +7,24 @@
> [...]
> +  version = "0-unstable-2025-05-28";
>  
>    src = fetchFromGitHub {
>      owner = "berarma";
>      repo = "new-lg4ff";
> -    rev = "6100a34c182536c607af80e119d54a66c6fb2a23";
> -    sha256 = "sha256-90PnQDGwp94ELvWx6p8QiZucYmTbH3N0GiZbj3fo25g=";
> +    rev = "2092db19f7b40854e0427a1b2e39eda9f8d0c3cd";

There's a version tag for this revision `0.5.0`
