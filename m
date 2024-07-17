From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 08:29:50 +0000
Message-ID: <326372.rc1680652303@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680652303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,257 @@
> [...]
> +          description = "Automatically start LibreOffice when Gotenberg starts. If false, Chromium will start on the first conversion request that uses it.";
> +        };
> +
> +        disableRoutes = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = "Disable all routes allowing LibreOffice-based conversion.";
> +        };

```suggestion
        };

      package = mkPackageOption pkgs "libreoffice" { };
```
