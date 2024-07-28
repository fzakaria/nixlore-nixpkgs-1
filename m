From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Sun, 28 Jul 2024 23:05:50 +0000
Message-ID: <330702.rc1694354702@nixpkgs.nixlore.dev>
In-Reply-To: <330702.patch.0aa752df930b@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev> <330702.patch.0aa752df930b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#discussion_r1694354702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/premailer/default.nix b/pkgs/development/python-modules/premailer/default.nix
> @@ -3,38 +3,44 @@
> [...]
>      cachetools
>      cssselect
>      cssutils
>      lxml
>      requests
>    ];
>  
> +  doCheck = false; # PyPI tarball dont include tests

Why not fetch from source then?
