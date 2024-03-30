From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Sat, 30 Mar 2024 17:51:03 +0000
Message-ID: <299841.rc1545469218@nixpkgs.nixlore.dev>
In-Reply-To: <299841.rc1544349319@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.rc1544349319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1545469218
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -29,6 +29,18 @@ in
>  
>      highPriority = mkEnableOption "high priority capability for monado-service"
>        // mkOption { default = true; };
> +
> +    environment = mkOption {
> +      type = types.attrsOf types.str;

Okay, that makes sense, I'll change it
