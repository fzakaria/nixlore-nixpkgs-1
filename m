From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_16: 2.16.2 -> 2.16.3
Date: Sun, 17 Mar 2024 14:50:35 +0000
Message-ID: <296670.rc1527528760@nixpkgs.nixlore.dev>
In-Reply-To: <296670.patch.d1885787f6ab@nixpkgs.nixlore.dev>
References: <296670@nixpkgs.nixlore.dev> <296670.patch.d1885787f6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296670#discussion_r1527528760
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -226,11 +226,8 @@ in lib.makeExtensible (self: ({
>    };
>  
>    nix_2_16 = common {
> -    version = "2.16.2";
> -    hash = "sha256-VXIYCDkvAWeMoU0W2ZI0TeOszCZA1o8trz6YCPFD5ac=";
> -    patches = [
> -      patch-rapidcheck-shared
> -    ];

This patch was already applied in 2.16.3

https://github.com/NixOS/nix/commit/45ac34e90caf98e33a02c0eeb0e6b19d02ef0677
