From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Sun, 06 Apr 2025 11:06:11 +0000
Message-ID: <389437.rc2030117281@nixpkgs.nixlore.dev>
In-Reply-To: <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2030117281
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -48,69 +54,102 @@ stdenv.mkDerivation rec {
> [...]
> +      iptables
> +      kmod
>        libxml2
>        libxslt
>        pkg-config
>        python3
>        python3.pkgs.wrapPython
> +      sysctl

Also
