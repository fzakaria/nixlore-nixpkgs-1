From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 20:20:10 +0000
Message-ID: <278529.rc1676422980@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1675042829@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1675042829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1676422980
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +, stdenv
> +, fetchurl
> +, libsForQt5
> +, dpkg
> +, parted
> +, udev
> +, libewf-legacy
> +, libbfio

GitHub interface is sub subpar.

You can use the bulldozer method:

- Save guymager/package.nix to a safe location (say ~/backups/)
- create a local `patch-9` branch
- get back guymager/package.nix
- commit and force-push
