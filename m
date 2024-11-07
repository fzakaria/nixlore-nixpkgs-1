From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add musl compatibility patches
Date: Thu, 07 Nov 2024 06:54:13 +0000
Message-ID: <342711.rc1832146861@nixpkgs.nixlore.dev>
In-Reply-To: <342711.rc1826574917@nixpkgs.nixlore.dev>
References: <342711@nixpkgs.nixlore.dev> <342711.rc1826574917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342711#discussion_r1832146861
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -56,6 +56,18 @@ stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/alpinelinux/aports/cb880042d48d77af412d4688f24b8310ae44f55f/main/nfs-utils/musl-getservbyport.patch";
>        sha256 = "1fqws9dz8n1d9a418c54r11y3w330qgy2652dpwcy96cm44sqyhf";
>      })
> +    (fetchpatch {

Oh, yes that also works.
