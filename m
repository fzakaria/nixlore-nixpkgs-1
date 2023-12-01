From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 10.5.0 -> 10.5.1
Date: Fri, 01 Dec 2023 19:05:35 +0000
Message-ID: <271490.rc1412476417@nixpkgs.nixlore.dev>
In-Reply-To: <271490.patch.3994688356e7@nixpkgs.nixlore.dev>
References: <271490@nixpkgs.nixlore.dev> <271490.patch.3994688356e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271490#discussion_r1412476417
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18290,8 +18290,6 @@ with pkgs;
>  
>    karma-runner = callPackage ../development/tools/karma-runner { };
>  
> -  phpunit = callPackage ../development/tools/misc/phpunit { };

Is this an accident, or was this on purpose?
