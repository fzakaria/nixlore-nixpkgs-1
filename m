From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Sat, 30 Mar 2024 12:17:40 +0000
Message-ID: <269460.rc1545324656@nixpkgs.nixlore.dev>
In-Reply-To: <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1545324656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pghero.nix b/nixos/modules/services/misc/pghero.nix
> @@ -0,0 +1,138 @@
> [...]
> +      '';
> +    };
> +
> +    extraArgs = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [ ];
> +      description = lib.mdDoc ''
> +        Additional command-line arguments for the systemd service.

Can we link some upstream doc to find out more about the supported args?
