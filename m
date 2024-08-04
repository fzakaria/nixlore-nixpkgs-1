From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Swift: remove dtzwill and create team
Date: Sun, 04 Aug 2024 13:51:18 +0000
Message-ID: <327960.rc1703211721@nixpkgs.nixlore.dev>
In-Reply-To: <327960.rc1703050056@nixpkgs.nixlore.dev>
References: <327960@nixpkgs.nixlore.dev> <327960.rc1703050056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327960#discussion_r1703211721
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16654,9 +16654,7 @@ with pkgs;
>    svdtools = callPackage ../development/embedded/svdtools { };
>  
>    swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
> -  inherit (swiftPackages) swift swiftpm sourcekit-lsp swift-format;
> -
> -  swiftpm2nix = callPackage ../development/tools/swiftpm2nix { };

> This was not removed at all. Indeed it was put under swiftPackages.

You are right :) sorry for the false alarm.
