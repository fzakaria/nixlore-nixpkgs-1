From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Wed, 03 Jul 2024 14:59:15 +0000
Message-ID: <299841.rc1664344148@nixpkgs.nixlore.dev>
In-Reply-To: <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1664344148
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -4,33 +4,29 @@
> [...]
>          Note that applications can bypass this option by setting an active
> -        runtime in a writable XDG_CONFIG_DIRS location like `~/.config`.
> -      '';
> -      default = false;
> -      example = true;
> -    };
> +        runtime in a writable XDG_CONFIG_DIRS location like `~/.config`
> +      '' // { default = true; };

Should this *really* be `true` by default?
