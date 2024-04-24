From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 24 Apr 2024 05:09:42 +0000
Message-ID: <271534.rc1577261887@nixpkgs.nixlore.dev>
In-Reply-To: <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.patch.a9c6372eba7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1577261887
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,38 +3,50 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "c3lang";
>      repo = pname;
> -    rev = "2246b641b16e581aec9059c8358858e10a548d94";
> -    sha256 = "VdMKdQsedDQCnsmTxO4HnBj5GH/EThspnotvrAscSqE=";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-iOljE1BRVc92NJZj+nr1G6KkBTCwJEUOadXHUDNoPGk=";

```suggestion
    hash = "sha256-iOljE1BRVc92NJZj+nr1G6KkBTCwJEUOadXHUDNoPGk=";
```
