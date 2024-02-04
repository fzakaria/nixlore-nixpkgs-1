From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badlion-client: 3.15.0 -> 4.1.2
Date: Sun, 04 Feb 2024 04:58:10 +0000
Message-ID: <272828.rc1477178513@nixpkgs.nixlore.dev>
In-Reply-To: <272828.patch.7daeb694efae@nixpkgs.nixlore.dev>
References: <272828@nixpkgs.nixlore.dev> <272828.patch.7daeb694efae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272828#discussion_r1477178513
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "badlion-client";
> -  version = "3.15.0";
> +  version = "4.0.0";
>  
>    src = fetchurl {
>      url = "https://client-updates-cdn77.badlion.net/BadlionClient";
> -    hash = "sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=";
> +    hash = "sha256-qI/5eNgaDgyLC9NOrHaDkITZsYsBLTOyqzGwobUDKh8=";

the hash changed again, 
is there a stable URL that we can use ?
