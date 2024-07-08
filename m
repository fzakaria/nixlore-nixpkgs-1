From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: update to python3.12, fix build
Date: Mon, 08 Jul 2024 05:46:27 +0000
Message-ID: <325292.rc1668024105@nixpkgs.nixlore.dev>
In-Reply-To: <325292.rc1667893187@nixpkgs.nixlore.dev>
References: <325292@nixpkgs.nixlore.dev> <325292.rc1667893187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325292#discussion_r1668024105
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -71,7 +72,7 @@
>    pkg-config,
>    potrace,
>    pugixml,
> -  python311Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
> +  python312Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340

the comment about "python3.pkgs" ? my comment is about `python3Packages`
