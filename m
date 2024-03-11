From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 19:47:16 +0000
Message-ID: <295087.rc1520345068@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520309744@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520309744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520345068
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -58,6 +57,12 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.freedesktop.org/polkit/polkit/-/commit/7ba07551dfcd4ef9a87b8f0d9eb8b91fabcb41b3.patch";
>        sha256 = "ebbLILncq1hAZTBMsLm+vDGw6j0iQ0crGyhzyLZQgKA=";
>      })
> +
> +    # FIXME: Fixes build for version 124, remove after next release

Thanks for reviewing, will do.

Huh, where is this variable from? Is this just a pkg-config feature I don't know about? I can find `PKG_CONFIG_SYSTEMD_SYSUSERSDIR` used in gnome-initial-setup in nixpkgs but don't know where this is from.
