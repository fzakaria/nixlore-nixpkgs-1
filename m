From: "danihek" <danihek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Thu, 12 Dec 2024 05:23:49 +0000
Message-ID: <364360.rc1881398354@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1881159466@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1881159466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881398354
X-GitHub-Login: danihek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3755,6 +3755,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  hellwal = callPackage ./../by-name/he/hellwal/package.nix {
> +    stdenv = gccStdenv;

Oh, it's fine, thank you for answering and teaching me :D
I did that, should be all good now :)
