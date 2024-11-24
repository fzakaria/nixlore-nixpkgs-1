From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha-agent: add updateScript; 0.20.3 -> 0.20.5
Date: Sun, 24 Nov 2024 13:35:49 +0000
Message-ID: <358660.rc1855452290@nixpkgs.nixlore.dev>
In-Reply-To: <358660.patch.b84c7c214ee1@nixpkgs.nixlore.dev>
References: <358660@nixpkgs.nixlore.dev> <358660.patch.b84c7c214ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358660#discussion_r1855452290
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nezha-agent.nix b/nixos/modules/services/monitoring/nezha-agent.nix
> @@ -52,6 +52,20 @@ in
>            Disable executing the command from dashboard.
>          '';
>        };
> +      disableNat = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Why are these options true by default?
