From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 20:07:29 +0000
Message-ID: <295087.rc1520367113@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520309744@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520309744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520367113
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

> It is [quite recent feature](https://gitlab.freedesktop.org/pkg-config/pkg-config/-/commit/ae0a8b1ad5e40f68fc09ffedac215e038a50f070#124c0becfe68b1ef671f49ed2b9d24779ace126f_341_341). Most online manpages do not seem to know it, even thought it was introduced eight years ago.

Woah, it's really that generic! 😮 That's so nice, thanks for the hint. :smile:
