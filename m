From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Wed, 29 May 2024 11:37:29 +0000
Message-ID: <269460.rc1618729881@nixpkgs.nixlore.dev>
In-Reply-To: <269460.rc1545324656@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.rc1545324656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1618729881
X-GitHub-Login: tie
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

Done.
