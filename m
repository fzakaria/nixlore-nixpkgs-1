From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/openvpn: configs supports customArguments
Date: Sun, 29 Dec 2024 15:39:03 +0000
Message-ID: <329265.rc1899152650@nixpkgs.nixlore.dev>
In-Reply-To: <329265.rc1829558040@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev> <329265.rc1829558040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265#discussion_r1899152650
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -1,12 +1,28 @@
> [...]
> -with lib;
> +# with lib;
>  
>  let
>  
>    cfg = config.services.openvpn;
>  
>    inherit (pkgs) openvpn;

Will use another PR for cleaner diff
