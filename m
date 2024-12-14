From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.6.2 -> 2.8.0
Date: Sat, 14 Dec 2024 08:51:44 +0000
Message-ID: <353324.rc1884983801@nixpkgs.nixlore.dev>
In-Reply-To: <353324.patch.1b84cdab493a@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev> <353324.patch.1b84cdab493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324#discussion_r1884983801
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
> @@ -38,14 +43,21 @@ let
>      bubblewrap
>      git
>      python3Packages.virtualenv
> -    tr-patcher
> -    tes3cmd
> -    imagemagick

Still required https://github.com/NixOS/nixpkgs/pull/353324#issuecomment-2489821369
