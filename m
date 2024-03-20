From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dipc: init at 1.0.0
Date: Wed, 20 Mar 2024 02:34:33 +0000
Message-ID: <296404.rc1531453314@nixpkgs.nixlore.dev>
In-Reply-To: <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
References: <296404@nixpkgs.nixlore.dev> <296404.patch.265039b115dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296404#discussion_r1531453314
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-t+G8eQufZPge9vyz6jdET7PZ76eQkCyPt0m2CYzIuD0=";
> +
> +  meta = with lib; {
> +    description = "Convert your favorite images and wallpapers with your favorite color palettes/themes";
> +    homepage = "https://github.com/doprz/dipc";
> +    license = with licenses; [ mit free ];

```suggestion
    license = with licenses; [ mit asl20 ];
```
> dipc is dual-licensed under the terms of both the MIT License and the Apache License 2.0
> 
> SPDX-License-Identifier: MIT OR Apache-2.0
