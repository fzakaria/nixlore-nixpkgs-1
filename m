From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.mitoClone2: fix build
Date: Sat, 27 Apr 2024 07:40:22 +0000
Message-ID: <302202.rc1581751910@nixpkgs.nixlore.dev>
In-Reply-To: <302202.patch.b8347ba4326b@nixpkgs.nixlore.dev>
References: <302202@nixpkgs.nixlore.dev> <302202.patch.b8347ba4326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302202#discussion_r1581751910
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -546,6 +546,8 @@ let
>      bayesWatch = [ pkgs.boost.dev ];
>      clustermq = [  pkgs.pkg-config ];
>      coga = [ pkgs.gsl.dev ];
> +    deepSNV = with pkgs; [ xz.dev bzip2.dev zlib.dev ];

Since the PR fixing deepSVN has been merged, you could remove this commit from this PR, no? Would also explain why there are conflicts.
