From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.17.4 -> 0.19.1
Date: Wed, 03 Apr 2024 10:09:08 +0000
Message-ID: <299776.rc1549410078@nixpkgs.nixlore.dev>
In-Reply-To: <299776.patch.7de8786e7cf4@nixpkgs.nixlore.dev>
References: <299776@nixpkgs.nixlore.dev> <299776.patch.7de8786e7cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299776#discussion_r1549410078
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -38,8 +38,8 @@ let
>  in
>  rec {
>    shards_0_17 = generic {
> -    version = "0.17.4";
> -    hash = "sha256-DAFKmr57fW2CWiexbP4Mvoqfh9ALpYEZv3NFK4Z4Zo4=";
> +    version = "0.18.0";

That would be `shards_0_18`...
