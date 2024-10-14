From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {clang-sierraHack{,-stdenv},tests.macOSSierraShared}: drop
Date: Mon, 14 Oct 2024 17:39:47 +0000
Message-ID: <346730.rc1799875665@nixpkgs.nixlore.dev>
In-Reply-To: <346730.patch.b2cb2a8d44ba@nixpkgs.nixlore.dev>
References: <346730@nixpkgs.nixlore.dev> <346730.patch.b2cb2a8d44ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346730#discussion_r1799875665
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -252,6 +252,8 @@ mapAliases {
>    cloog_0_18_0 = throw "cloog_0_18_0 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
>    cloogppl = throw "cloogppl has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
>    clang-ocl = throw "'clang-ocl' has been replaced with 'rocmPackages.clang-ocl'"; # Added 2023-10-08
> +  clang-sierraHack = throw "clang-sierraHack has been removed because it solves a problem that no longer seems to exist. Hey, what were you even doing with that thing anyway?"; # Added 2024-10-05

I love it
