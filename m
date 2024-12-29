From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quicktile: init at 0.4.0, nixos/quicktile: init module
Date: Sun, 29 Dec 2024 22:51:48 +0000
Message-ID: <355076.rc1899204429@nixpkgs.nixlore.dev>
In-Reply-To: <355076.patch.19f12ed1938c@nixpkgs.nixlore.dev>
References: <355076@nixpkgs.nixlore.dev> <355076.patch.19f12ed1938c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355076#discussion_r1899204429
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/quicktile.nix b/nixos/modules/services/x11/quicktile.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +        Recognized keys and their values can be found at <https://ssokolow.com/quicktile/config.html>.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackage = [ pkgs.quicktile ];

```suggestion
    environment.systemPackages = [ pkgs.quicktile ];
```
