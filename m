From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 07:00:17 +0000
Message-ID: <285233.rc1477190713@nixpkgs.nixlore.dev>
In-Reply-To: <285233.rc1477162071@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.rc1477162071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477190713
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +      scripts = [ "bin/xdg-screensaver" ];
> +      interpreter = "${bash}/bin/bash";
> +      inputs = commonDeps ++ [ nettools perl procmail procps ];
> +      fake.external = commonFakes ++ [
> +        "dcop"
> +        "mate-screensaver-command"
> +        "xautolock"
> +        "xscreensaver-command"

Same.
