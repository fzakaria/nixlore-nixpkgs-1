From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:13:10 +0000
Message-ID: <390801.rc2850154121@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850154121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/smfc.nix b/nixos/modules/hardware/smfc.nix
> @@ -0,0 +1,171 @@
> [...]
> +          # CPU and HD zones are swapped (bool, default=0).
> +          swapped_zones = 0;
> +        }
> +      '';
> +    };
> +    cpuZone = mkOption {
> +      description = "CPU temperature configuration";
> +      type = types.attrs;

same
