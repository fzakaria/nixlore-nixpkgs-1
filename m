From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-data: 0.38.20211002 -> 0.38.20231116
Date: Fri, 17 Nov 2023 08:26:52 +0000
Message-ID: <267825.rc1396856912@nixpkgs.nixlore.dev>
In-Reply-To: <267825.patch.ad152c62f8c1@nixpkgs.nixlore.dev>
References: <267825@nixpkgs.nixlore.dev> <267825.patch.ad152c62f8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267825#discussion_r1396856912
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/rime-data/default.nix b/pkgs/data/misc/rime-data/default.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "0.38.20231116";
>  
>    src = fetchFromGitHub {
>      owner = "rime";
>      repo = "plum";
> -    rev = "1730556e1da5a08bb8e0a656c4780a46851a2913";
> +    rev = "6f502ff6fa87789847fa18200415318e705bffa4";
>      sha256 = "sha256-D7rPUxcB3QkCtisfBLHPiqfgL5lqmxjSiuEcpE63elw=";

Why sha256 no changed?
