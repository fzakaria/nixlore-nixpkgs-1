From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Wed, 09 Oct 2024 01:21:26 +0000
Message-ID: <347354.rc1792670769@nixpkgs.nixlore.dev>
In-Reply-To: <347354.patch.1ed5f3428e74@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev> <347354.patch.1ed5f3428e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#discussion_r1792670769
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31986,7 +31986,7 @@ with pkgs;
>  
>    plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
>  
> -  plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
> +  plover = throw "`plover` has been removed: use `pythonPackages.plover` instead";

Why not an alias?
