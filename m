From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Sun, 04 Aug 2024 13:34:38 +0000
Message-ID: <332229.rc1703203337@nixpkgs.nixlore.dev>
In-Reply-To: <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev> <332229.patch.9b47cd16eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#discussion_r1703203337
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -61,96 +63,103 @@
> [...]
> -      cairo
> -      coreutils
> -      cups
> -      curl
> -      dbus
> -      expat
> -      flac
> +      glib

Items were ordered alphabetically.
It's preferable to keep them alphabetically ordered, particularly on large lists.
