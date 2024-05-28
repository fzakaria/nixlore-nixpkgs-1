From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:09:54 +0000
Message-ID: <315176.rc1616644940@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.8d5db1db1619@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.8d5db1db1619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616644940
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/iconv.nix b/pkgs/os-specific/bsd/freebsd/pkgs/iconv.nix
> @@ -0,0 +1,12 @@
> +{
> +  mkDerivation,
> +  libcapsicum,
> +  libcasper,
> +}:
> +mkDerivation {
> +  path = "usr.bin/iconv";

libiconv in all-packages.nix should be updated to use this.  Is that coming later?
