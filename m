From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotube: add aarch64 support
Date: Fri, 27 Sep 2024 09:20:32 +0000
Message-ID: <344837.rc1778309621@nixpkgs.nixlore.dev>
In-Reply-To: <344837.rc1778307260@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev> <344837.rc1778307260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837#discussion_r1778309621
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -75,12 +76,20 @@ let
> [...]
> +
> +    else
> +      "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
> +
>    linux = stdenv.mkDerivation {
>      inherit pname version meta;
>  
>      src = fetchArtifact {

this was already using fetchArtifact before, so I don't know if it's appropriate for this pr
