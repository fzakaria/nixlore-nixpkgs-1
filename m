From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:07:04 +0000
Message-ID: <310617.rc1637091159@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.0d7dc9e3fecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637091159
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18118,9 +18118,11 @@ with pkgs;
>  
>    b4 = callPackage ../development/tools/b4 { };
>  
> -  babeltrace = callPackage ../development/tools/misc/babeltrace/v1.nix { };
> +  babeltracePackages = callPackage ../development/tools/misc/babeltrace { };

This is too much IMO..
