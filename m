From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:13:02 +0000
Message-ID: <390801.rc2850153757@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850153757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/smfc.nix b/nixos/modules/hardware/smfc.nix
> @@ -0,0 +1,171 @@
> [...]
> +      description = "Debug level. 0-NONE, 1-ERROR(default), 2-CONFIG, 3-INFO, 4-DEBUG";
> +      type = types.int;
> +      default = 1;
> +    };
> +
> +    ipmi = mkOption {
> +      description = "IPMI / general settings";
> +      type = types.attrs;

Please use a submodule to be able to merge different declerations of this type.
