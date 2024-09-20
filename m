From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Fri, 20 Sep 2024 07:16:50 +0000
Message-ID: <343031.rc1768108353@nixpkgs.nixlore.dev>
In-Reply-To: <343031.rc1767576572@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.rc1767576572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1768108353
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -42,6 +42,17 @@ let
>    inherit (import ../../build-support/lib/cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
>    inherit (import ../../build-support/lib/meson.nix { inherit lib stdenv; }) makeMesonFlags;
>  
> +  /**
> +    This function returns a derivation.

@roberth Feedback appreciated :heart: 
The only issue here is that the term `package attribute set` is vague and not defined anywhere. (At least i couldn't find it)

I now just made a first approach that we can use to iterate on and move it into the glossary once it exists.
