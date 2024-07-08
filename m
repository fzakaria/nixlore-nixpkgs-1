From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: update to python3.12, fix build
Date: Mon, 08 Jul 2024 03:13:29 +0000
Message-ID: <325292.rc1667893187@nixpkgs.nixlore.dev>
In-Reply-To: <325292.patch.4dbf1080fdf6@nixpkgs.nixlore.dev>
References: <325292@nixpkgs.nixlore.dev> <325292.patch.4dbf1080fdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325292#discussion_r1667893187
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

```suggestion
  python3Packages, # must use instead of python3.pkgs, see https://github.com/NixOS/nixpkgs/issues/211340
```
python3Packages is python312Packages

also version overrides should be done in all-packages.nix

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults
