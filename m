From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sketchybar: 2.17.1 -> 2.18.0
Date: Sun, 29 Oct 2023 00:50:53 +0000
Message-ID: <263975.rc1375340636@nixpkgs.nixlore.dev>
In-Reply-To: <263975.patch.508da6535508@nixpkgs.nixlore.dev>
References: <263975@nixpkgs.nixlore.dev> <263975.patch.508da6535508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263975#discussion_r1375340636
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -21,17 +22,18 @@ let
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-QilZurp4QkwOo4jbYXMs4SesqyXXsEgF8dDwt/Kv94s=";
> +    hash = "sha256-GeFB+eE/NW9ZopwVSmSfMK3WiJLCJNXOdmQpYc3m8WE=";
>    };
>  
>    buildInputs = [
>      AppKit
> +    Carbon

Thanks, looks like I missed Carbon being re-added in in 16.4 when I bumped to 17.0.
