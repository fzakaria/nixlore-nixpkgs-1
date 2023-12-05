From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.44 -> 0.4.3
Date: Tue, 05 Dec 2023 13:42:46 +0000
Message-ID: <272219.rc1415634228@nixpkgs.nixlore.dev>
In-Reply-To: <272219.rc1415632442@nixpkgs.nixlore.dev>
References: <272219@nixpkgs.nixlore.dev> <272219.rc1415632442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272219#discussion_r1415634228
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -76,11 +76,6 @@ stdenv.mkDerivation {
>      cp -r ${boehmgcStatic}/lib/* ./thirdparty/tcc/lib
>    '';
>  
> -  # vcreate_test.v requires git, so we must remove it when building the tools.

I wonder if this might be important for build-time testing...
I should probably see if we can get tests in this derivation at some point.
