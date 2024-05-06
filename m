From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 06 May 2024 09:54:21 +0000
Message-ID: <307683.rc1590785455@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1590785455
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "radiance";
> +  version = "5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBNL-ETA";
> +    repo = "radiance";
> +    rev = "4ee3297";

```suggestion
    rev = "refs/tags/rad5R4";
```
preferring the tag so it's clear we're not picking a random commit
