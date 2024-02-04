From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 01:42:56 +0000
Message-ID: <285233.rc1477159226@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477159226
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "gnomevfs-info"
> +        "gvfs-info"
> +        "kde4-config"
> +        "kfile"
> +        "kmimetypefinder"
> +        "kmimetypefinder5"
> +        "ktraderclient"
> +        "ktradertest"

Not sure about `kfile`, but `kmimetypefinder*` appear to be from libsForQt5.kde-cli-tools. Looks like at least one `ktrader*` is there as well.
