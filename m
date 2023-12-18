From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add hmacKey support
Date: Mon, 18 Dec 2023 22:44:35 +0000
Message-ID: <270260.rc1430721328@nixpkgs.nixlore.dev>
In-Reply-To: <270260.rc1427913510@nixpkgs.nixlore.dev>
References: <270260@nixpkgs.nixlore.dev> <270260.rc1427913510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270260#discussion_r1430721328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -434,6 +441,10 @@ in
>          LFS_JWT_SECRET = "#lfsjwtsecret#";
>        };
>  
> +      camo = {
> +        HMAC_KEY = "#hmackey#";

good catch, changed that
