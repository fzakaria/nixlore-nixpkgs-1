From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.13.0 -> 0.14.2
Date: Mon, 05 Feb 2024 08:41:17 +0000
Message-ID: <286450.rc1477830302@nixpkgs.nixlore.dev>
In-Reply-To: <286450.patch.e92b258c89ce@nixpkgs.nixlore.dev>
References: <286450@nixpkgs.nixlore.dev> <286450.patch.e92b258c89ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286450#discussion_r1477830302
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lychee/default.nix b/pkgs/tools/networking/lychee/default.nix
> @@ -9,20 +9,18 @@
> [...]
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "criterion-0.4.0" = "sha256-0EKLRdxbH2czkZjmuaYLzkTBU687y6Iw9yqNV2TbsDw=";
> -    };
> +    # }

it should now be possible to remove Cargo.lock and use `cargoHash` instead
