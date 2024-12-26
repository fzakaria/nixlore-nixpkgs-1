From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Thu, 26 Dec 2024 10:23:01 +0000
Message-ID: <361257.rc1897826343@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.6336c2ac18f1@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.6336c2ac18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1897826343
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -1,42 +1,40 @@
> [...]
> -with lib;
> -
>  let
>  
>    cfg = config.networking.supplicant;
>  
> -  # We must escape interfaces due to the systemd interpretation
> +  # We must lib.escape interfaces due to the systemd interpretation

I don't think you meant to put `lib` here
