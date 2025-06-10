From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Tue, 10 Jun 2025 19:30:46 +0000
Message-ID: <379994.rc2138632561@nixpkgs.nixlore.dev>
In-Reply-To: <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2138632561
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    astal.bluetooth
> +    astal.cava
> +    astal.hyprland
> +    astal.mpris
> +    astal.network
> +    astal.notifd
> +    astal.powerprofiles
> +    # https://github.com/NixOS/nixpkgs/pull/374302

```suggestion
    # FIXME: add it back when https://github.com/NixOS/nixpkgs/pull/374302 is merged
```
