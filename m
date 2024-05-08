From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Wed, 08 May 2024 05:14:48 +0000
Message-ID: <309788.rc1593394468@nixpkgs.nixlore.dev>
In-Reply-To: <309788.rc1593355949@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev> <309788.rc1593355949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#discussion_r1593394468
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix

Added unused `is14` / `atLeast14`. Aren't those local variables? Those might be easier to add at the first use.
