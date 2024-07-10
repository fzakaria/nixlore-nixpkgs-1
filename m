From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: use correct Python version
Date: Wed, 10 Jul 2024 07:54:54 +0000
Message-ID: <326044.rc1671802444@nixpkgs.nixlore.dev>
In-Reply-To: <326044.rc1671738300@nixpkgs.nixlore.dev>
References: <326044@nixpkgs.nixlore.dev> <326044.rc1671738300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326044#discussion_r1671802444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -71,7 +71,7 @@
>    pkg-config,
>    potrace,
>    pugixml,
> -  python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
> +  python311Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340

> See the comment by @kirillrdy ([#325292 (comment)](https://github.com/NixOS/nixpkgs/pull/325292#discussion_r1667893187))

That's just personal preference regarding style and has nothing to do with whether Python 3.11 or 3.12 should be used.
