From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: fix build
Date: Sat, 20 Jan 2024 18:27:47 +0000
Message-ID: <282374.rc1460595605@nixpkgs.nixlore.dev>
In-Reply-To: <282374.rc1460592839@nixpkgs.nixlore.dev>
References: <282374@nixpkgs.nixlore.dev> <282374.rc1460592839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282374#discussion_r1460595605
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "${pname}-${version}/src";
>  
> +  CXXFLAGS = [

Sorry. ~~Will update.~~ Updated.
