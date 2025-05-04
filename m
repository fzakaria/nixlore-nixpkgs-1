From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.devtools: fix build
Date: Sun, 04 May 2025 11:05:54 +0000
Message-ID: <404022.rc2072587001@nixpkgs.nixlore.dev>
In-Reply-To: <404022.patch.7a0ab8563b3e@nixpkgs.nixlore.dev>
References: <404022@nixpkgs.nixlore.dev> <404022.patch.7a0ab8563b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404022#discussion_r2072587001
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
> @@ -25,14 +23,22 @@ buildPythonPackage rec {
>      hash = "sha256-1HFbNswdKa/9cQX0Gf6lLW1V5Kt/N4X6/5kQDdzp1Wo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Please add the patch as file.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
