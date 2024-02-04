From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 07:01:03 +0000
Message-ID: <285233.rc1477190820@nixpkgs.nixlore.dev>
In-Reply-To: <285233.rc1477162959@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.rc1477162959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477190820
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "qtxdg-mat"
> +      ];
> +      fix."/usr/bin/file" = true;
> +      keep = {
> +        "$KDE_SESSION_VERSION" = true;
> +        "$KTRADER" = true;
> +      };
> +    }

Missed that, added the prologue, kbuildsycoca is KDE stuff that we should not be pulling in.
