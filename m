From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mairix: switch to GitHub, unbreak on GCC 14
Date: Mon, 10 Mar 2025 09:35:50 +0000
Message-ID: <388550.rc1986925714@nixpkgs.nixlore.dev>
In-Reply-To: <388550.patch.b88e0c16768f@nixpkgs.nixlore.dev>
References: <388550@nixpkgs.nixlore.dev> <388550.patch.b88e0c16768f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388550#discussion_r1986925714
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mairix/package.nix b/pkgs/by-name/ma/mairix/package.nix
> @@ -24,9 +26,6 @@ stdenv.mkDerivation rec {
>      flex
>    ];
>  
> -  # https://github.com/rc0/mairix/pull/19
> -  patches = [ ./mmap.patch ];

remove patch from repo
