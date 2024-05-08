From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Wed, 08 May 2024 04:01:35 +0000
Message-ID: <309788.rc1593355949@nixpkgs.nixlore.dev>
In-Reply-To: <309788.patch.10a5379763d2@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev> <309788.patch.10a5379763d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#discussion_r1593355949
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix

Needs definitions of `atLeast14` and `is14`. I actually need that for some of my clang 18 patches.
