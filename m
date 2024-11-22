From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Fri, 22 Nov 2024 18:44:21 +0000
Message-ID: <358115.rc1854488453@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1854136024@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1854136024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854488453
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -1,77 +1,66 @@
> [...]
> +  pkg-config,
> +  python3,
> +  qt6,
> +  stdenv,
> +  trackerSearch ? true,
> +  webuiSupport ? true,
> +  zlib,
>  }:

It doesn't really matter if lib and stdenv are first. This is more of a structure preference, me liking things in alphabetical order.
