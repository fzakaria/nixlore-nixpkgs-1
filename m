From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 01 Dec 2023 20:38:01 +0000
Message-ID: <271493.rc1412553085@nixpkgs.nixlore.dev>
In-Reply-To: <271493.patch.747e191e565f@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.patch.747e191e565f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1412553085
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37738,6 +37738,8 @@ with pkgs;
>  
>    EmptyEpsilon = callPackage ../games/empty-epsilon { };
>  
> +  en-croissant = callPackage ../games/en-croissant { };

new packages should be added into pkgs/by-name 

you can read more about it https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
