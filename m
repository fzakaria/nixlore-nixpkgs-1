From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sat, 03 Feb 2024 18:28:26 +0000
Message-ID: <285233.rc1477110051@nixpkgs.nixlore.dev>
In-Reply-To: <285233.rc1476921015@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.rc1476921015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477110051
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,226 @@ let
> [...]
> +        "pcmanfm"
> +        "qtxdg-mat"
> +        "run-mailcap"
> +        "rundll32.exe"
> +        "wslpath"
> +
> +        # actually part of a doc string, resholve bug?
> +        "troublesome"

For posterity, they already have a MR open for this: https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/106
