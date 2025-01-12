From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:20:36 +0000
Message-ID: <372184.rc1912519708@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912519708
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
> +  igir,
> +  nodejs,
>  }:
> -
>  buildNpmPackage rec {
>    pname = "igir";
> -  version = "2.11.0";
> +  version = "3.0.1";

I would personally rather we update the package to the latest unstable instead of patching the release, mostly because the patch is quite significant and will just be short-lived.

The changes from the release are mainly dependency updates, so I imagine the package will function fine since if there were any breaking changes, upstream would have probably fixed it by now.

> but that would've included a few more dependency updates and I wanted to keep the difference to the tagged version as minimal as possible.

I don't see the issue with this. Can you elaborate further?
