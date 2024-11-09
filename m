From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 17:11:05 +0000
Message-ID: <354543.rc1835473225@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835445747@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835445747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835473225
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

I see. I just can't figure out what are actually scanned and recorded by search.nixos.org. Intuitively I guess putting everything in `passthru` (the current solution) not be a good idea.
