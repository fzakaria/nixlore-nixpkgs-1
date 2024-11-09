From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 17:48:36 +0000
Message-ID: <354543.rc1835478809@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835445747@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835445747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835478809
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4609,8 +4609,6 @@ with pkgs;
>  
>    navilu-font = callPackage ../data/fonts/navilu { stdenv = stdenvNoCC; };
>  
> -  nerdfonts = callPackage ../data/fonts/nerdfonts { };

It does work. Thank you!
