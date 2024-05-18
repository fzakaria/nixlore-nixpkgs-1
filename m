From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: build from source
Date: Sat, 18 May 2024 17:10:36 +0000
Message-ID: <312547.rc1605820063@nixpkgs.nixlore.dev>
In-Reply-To: <312547.rc1605637398@nixpkgs.nixlore.dev>
References: <312547@nixpkgs.nixlore.dev> <312547.rc1605637398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312547#discussion_r1605820063
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/apgdiff/default.nix b/pkgs/development/tools/database/apgdiff/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +, fetchFromGitHub
>  , jre
> +, makeWrapper
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +maven.buildMavenPackage rec {
>    version = "2.7.0";
>    pname = "apgdiff";

Thanks!
