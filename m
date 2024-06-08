From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: 6.18.14 -> 6.19.00
Date: Sat, 08 Jun 2024 20:41:42 +0000
Message-ID: <317643.rc1632106708@nixpkgs.nixlore.dev>
In-Reply-To: <317643.patch.69c89c5c6218@nixpkgs.nixlore.dev>
References: <317643@nixpkgs.nixlore.dev> <317643.patch.69c89c5c6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317643#discussion_r1632106708
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8252,8 +8252,6 @@ with pkgs;
>  
>    geteltorito = callPackage ../tools/misc/geteltorito { };
>  
> -  getmail6 = callPackage ../tools/networking/getmail6 { };

Why is this needed ? Is this on purpose ?
