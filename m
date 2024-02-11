From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Sun, 11 Feb 2024 04:44:25 +0000
Message-ID: <285660.rc1485462197@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1485462197
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    hardware.uinput.enable = true;
> +
> +    environment.systemPackages = [
> +      cfg.package
> +    ];

```suggestion
    environment.systemPackages = [ cfg.package ];
```
