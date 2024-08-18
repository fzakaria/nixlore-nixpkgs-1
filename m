From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Sun, 18 Aug 2024 05:43:46 +0000
Message-ID: <314716.rc1720898549@nixpkgs.nixlore.dev>
In-Reply-To: <314716.rc1720778248@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.rc1720778248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1720898549
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -24,6 +25,8 @@ stdenv.mkDerivation rec {
>  
>    # to update apply these patches with `git am *.patch` to https://git.savannah.gnu.org/git/make.git
>    patches = [
> +    # See patch message.
> +    ./make-cxx.patch

Updated the patch set as suggested in the comment above `patches`, cleaned up that a bit to use separate patches directory with improved docs.
