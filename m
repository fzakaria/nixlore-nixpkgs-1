From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbtools: fix build failure; improve
Date: Wed, 16 Jul 2025 06:38:35 +0000
Message-ID: <425444.rc2209407652@nixpkgs.nixlore.dev>
In-Reply-To: <425444.rc2208787503@nixpkgs.nixlore.dev>
References: <425444@nixpkgs.nixlore.dev> <425444.rc2208787503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425444#discussion_r2209407652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
> @@ -41,16 +44,29 @@ stdenv.mkDerivation rec {
>      readline
>    ];
>  
> +  postUnpack = ''

yes, yes
