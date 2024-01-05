From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Scale back maintainership on various packages
Date: Fri, 05 Jan 2024 04:00:20 +0000
Message-ID: <278808.rc1442474371@nixpkgs.nixlore.dev>
In-Reply-To: <278808.patch.ec7ed36af4c7@nixpkgs.nixlore.dev>
References: <278808@nixpkgs.nixlore.dev> <278808.patch.ec7ed36af4c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278808#discussion_r1442474371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31593,8 +31593,6 @@ with pkgs;
>  
>    fritzing = libsForQt5.callPackage ../applications/science/electronics/fritzing { };
>  
> -  fritzprofiles = with python3.pkgs; toPythonApplication fritzprofiles;
> -

Throw alias is missing
