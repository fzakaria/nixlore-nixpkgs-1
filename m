From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xdis: support new python minor versions
Date: Mon, 21 Oct 2024 07:50:46 +0000
Message-ID: <350138.rc1808273538@nixpkgs.nixlore.dev>
In-Reply-To: <350138.patch.394a7326067c@nixpkgs.nixlore.dev>
References: <350138@nixpkgs.nixlore.dev> <350138.patch.394a7326067c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350138#discussion_r1808273538
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -34,6 +33,18 @@ buildPythonPackage rec {
> [...]
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/rocky/python-xdis/commit/b412c878d0bc1b516bd01612d46d8830c36a14ad.patch";
> +      hash = "sha256-W1JuIXYLO6iyjWiSnzCoXzFsedZjesq31gEPgrtjxas=";
> +    })
>    ];
>  
>    propagatedBuildInputs = [

deprecated, please use dependencies
```suggestion
  dependencies = [
```
