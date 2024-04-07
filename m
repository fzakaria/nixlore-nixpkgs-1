From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megasync: 4.9.0.0 -> 4.9.1.0
Date: Sun, 07 Apr 2024 17:42:52 +0000
Message-ID: <302394.rc1555017862@nixpkgs.nixlore.dev>
In-Reply-To: <302394.patch.efee52f8e372@nixpkgs.nixlore.dev>
References: <302394@nixpkgs.nixlore.dev> <302394.patch.efee52f8e372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302394#discussion_r1555017862
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -72,7 +70,6 @@ mkDerivation rec {
>      ./noinstall-distro-version.patch
>      # megasync target is not part of the install rule thanks to a commented block
>      ./install-megasync.patch
> -    ./ffmpeg_44.patch

shouldn't we delete the patch file as well if we are not using it?
