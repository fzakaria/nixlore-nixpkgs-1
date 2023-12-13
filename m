From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.9.2 -> unstable-2023-11-20
Date: Wed, 13 Dec 2023 05:16:06 +0000
Message-ID: <273882.rc1424857747@nixpkgs.nixlore.dev>
In-Reply-To: <273882.rc1424812450@nixpkgs.nixlore.dev>
References: <273882@nixpkgs.nixlore.dev> <273882.rc1424812450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273882#discussion_r1424857747
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -10,13 +10,13 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "zoxide";
> -  version = "0.9.2";
> +  version = "unstable-20-11-2023";

I've also added a small explanation in the commit message as well.
let me know if I've missed anything.
