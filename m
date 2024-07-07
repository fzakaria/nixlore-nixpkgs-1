From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre-web: 0.6.21 -> 0.6.22
Date: Sun, 07 Jul 2024 13:32:08 +0000
Message-ID: <325264.rc1667695593@nixpkgs.nixlore.dev>
In-Reply-To: <325264.patch.40a7c18eb354@nixpkgs.nixlore.dev>
References: <325264@nixpkgs.nixlore.dev> <325264.patch.40a7c18eb354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325264#discussion_r1667695593
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -54,36 +60,23 @@ python.pkgs.buildPythonApplication rec {
>      ./db-migrations.patch
>    ];
>  
> -  # calibre-web doesn't follow setuptools directory structure. The following is taken from the script
> -  # that calibre-web's maintainer is using to package it:
> -  # https://github.com/OzzieIsaacs/calibre-web-test/blob/master/build/make_release.py

broken link.
