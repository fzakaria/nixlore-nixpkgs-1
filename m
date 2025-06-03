From: "transgwender" <transgwender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 21:53:16 +0000
Message-ID: <413463.rc2124991216@nixpkgs.nixlore.dev>
In-Reply-To: <413463.rc2123108003@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.rc2123108003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2124991216
X-GitHub-Login: transgwender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -844,6 +849,16 @@ in
>                  '';
>                };
>  
> +              flake = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                example = "github:NixOS/nixpkgs/master";

Yeah, I wasn't aware of any specific example, and it felt wrong to use myself as an example. We could, but I would rather have a good neutral example if one is available.
