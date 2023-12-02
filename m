From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Sat, 02 Dec 2023 23:33:35 +0000
Message-ID: <271444.rc1412895628@nixpkgs.nixlore.dev>
In-Reply-To: <271444.r1760990745@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev> <271444.r1760990745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#discussion_r1412895628
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -82,6 +83,7 @@ stdenv.mkDerivation rec {
>      libxmlb
>      libyaml
>      curl
> +    systemd

Added here: https://github.com/ximion/appstream/commit/c9aa12c8438c6cf88ab7d0e6aee9df032d52056e
