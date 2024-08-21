From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus-qt6: init at 3.4-0
Date: Wed, 21 Aug 2024 01:28:09 +0000
Message-ID: <324035.rc1724165295@nixpkgs.nixlore.dev>
In-Reply-To: <324035.patch.ea0f38754d3c@nixpkgs.nixlore.dev>
References: <324035@nixpkgs.nixlore.dev> <324035.patch.ea0f38754d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324035#discussion_r1724165295
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22615,8 +22622,6 @@ with pkgs;
>  
>    libqalculate = callPackage ../development/libraries/libqalculate { };
>  
> -  libqt5pas = libsForQt5.callPackage ../development/compilers/fpc/libqt5pas.nix { };

An alias for `libqt5pas` should be added to `pkgs/top-level/aliases.nix` for backwards compatibility
