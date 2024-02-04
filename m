From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 06:44:56 +0000
Message-ID: <285233.rc1477188895@nixpkgs.nixlore.dev>
In-Reply-To: <285233.rc1477155832@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.rc1477155832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477188895
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +      interpreter = "${bash}/bin/bash";
> +      inputs = commonDeps ++ [ gawk "${placeholder "out"}/bin" ];
> +      execer = [
> +        "cannot:${placeholder "out"}/bin/xdg-mime"
> +        "cannot:${placeholder "out"}/bin/xdg-open"
> +      ];
> +      fake.external = commonFakes ++ [
> +        "exo-open"

Same.
