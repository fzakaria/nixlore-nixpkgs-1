From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Wed, 17 Jan 2024 22:31:07 +0000
Message-ID: <271493.rc1456570601@nixpkgs.nixlore.dev>
In-Reply-To: <271493.rc1455835536@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.rc1455835536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1456570601
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37738,6 +37738,8 @@ with pkgs;
>  
>    EmptyEpsilon = callPackage ../games/empty-epsilon { };
>  
> +  en-croissant = callPackage ../by-name/en/en-croissant/package.nix { };
> +

correct, this is not needed
