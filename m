From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g4music: 3.7.2 -> 3.8 and rename package to gapless
Date: Thu, 25 Jul 2024 21:54:18 +0000
Message-ID: <330019.rc1692182812@nixpkgs.nixlore.dev>
In-Reply-To: <330019.patch.dd4feba20555@nixpkgs.nixlore.dev>
References: <330019@nixpkgs.nixlore.dev> <330019.patch.dd4feba20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330019#discussion_r1692182812
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30910,8 +30910,6 @@ with pkgs;
>  
>    svox = callPackage ../applications/audio/svox { };
>  
> -  g4music = callPackage ../applications/audio/g4music { };

This needs an alias in `top-level/aliases.nix`
