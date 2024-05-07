From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apostrophe: 2.6.3 -> 3.0
Date: Tue, 07 May 2024 02:04:35 +0000
Message-ID: <309031.rc1591725789@nixpkgs.nixlore.dev>
In-Reply-To: <309031.rc1591615972@nixpkgs.nixlore.dev>
References: <309031@nixpkgs.nixlore.dev> <309031.rc1591615972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309031#discussion_r1591725789
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -1,101 +1,115 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  inherit version src;
> +  pname = "apostrophe";
> +  pyproject = false;
> +
> +  postPatch =
> +    ''
> +      substituteInPlace build-aux/meson_post_install.py \

Okay I'll tell the developers
