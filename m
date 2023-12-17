From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_argos:_unstable-20230404_=E2=86=92_unstable-202?= =?utf-8?q?3-09-26?=
Date: Sun, 17 Dec 2023 19:36:45 +0000
Message-ID: <274134.rc1429250442@nixpkgs.nixlore.dev>
In-Reply-To: <274134.rc1427281034@nixpkgs.nixlore.dev>
References: <274134@nixpkgs.nixlore.dev> <274134.rc1427281034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274134#discussion_r1429250442
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "argos-unstable";
> -  version = "20230404";
> +  version = "20230926";

It was following an older format (before #149667). Adjusted.
