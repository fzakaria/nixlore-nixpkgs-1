From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 21:35:14 +0000
Message-ID: <345611.rc1797441222@nixpkgs.nixlore.dev>
In-Reply-To: <345611.rc1796508923@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev> <345611.rc1796508923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1797441222
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29251,7 +29251,6 @@ with pkgs;
>  
>    font-manager = callPackage ../by-name/fo/font-manager/package.nix {
>      libsoup = libsoup_3;

Changed in by-name and removed the entry in top-level/all-packages.nix
