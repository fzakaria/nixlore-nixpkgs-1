From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 10 Apr 2024 17:49:21 +0000
Message-ID: <271534.rc1559855265@nixpkgs.nixlore.dev>
In-Reply-To: <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1559855265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,24 +3,33 @@
> [...]
> +  version = "0.5";
>  
>    src = fetchFromGitHub {
>      owner = "c3lang";
>      repo = pname;
> -    rev = "2246b641b16e581aec9059c8358858e10a548d94";
> -    sha256 = "VdMKdQsedDQCnsmTxO4HnBj5GH/EThspnotvrAscSqE=";
> +    rev = "3255183ee49cb903be1c66717d90f35cbcae7f82";

In this case we should be able to point to the tag directly.

```suggestion
    rev = "refs/tags/v${version}";
```
