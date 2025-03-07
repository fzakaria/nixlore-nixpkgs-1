From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 07 Mar 2025 21:12:31 +0000
Message-ID: <387511.rc1985717236@nixpkgs.nixlore.dev>
In-Reply-To: <387511.patch.6d5c8ef7f5a1@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev> <387511.patch.6d5c8ef7f5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#discussion_r1985717236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
> @@ -0,0 +1,55 @@
> [...]
> +      default = { };
> +      description = "Dunst configuration, see dunst(5)";
> +    };
> +
> +    enableX11 = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = "Enable X11 support.";

```suggestion
      description = "Whether to enable X11 support.";
```
