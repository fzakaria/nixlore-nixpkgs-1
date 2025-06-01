From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:43:42 +0000
Message-ID: <412677.rc2118949947@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118949947
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/pushlog.nix b/nixos/modules/services/logging/pushlog.nix
> @@ -0,0 +1,171 @@
> [...]
> +        default = [ ];
> +      };
> +    };
> +  };
> +in
> +{
> +  options.services.pushlog = {
> +    enable = mkEnableOption "Enable pushlog service to forward journald logs to Pushover";

"Enable" is already included as part of the description, so what you have here is essentially "Whether to enable Enable..."

```suggestion
    enable = mkEnableOption "pushlog service to forward journald logs to Pushover";
```
