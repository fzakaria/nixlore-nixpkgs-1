From: "aymanbagabas" <aymanbagabas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-server: add extraFlags and openFirewall options
Date: Mon, 28 Oct 2024 02:18:32 +0000
Message-ID: <350717.rc1818289675@nixpkgs.nixlore.dev>
In-Reply-To: <350717.rc1815681736@nixpkgs.nixlore.dev>
References: <350717@nixpkgs.nixlore.dev> <350717.rc1815681736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350717#discussion_r1818289675
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -94,8 +110,8 @@ in
>          };
>  
>          userDb = lib.mkOption {
> -          default = null;
> -          type = lib.types.nullOr lib.types.path;
> +          default = "";

Done
