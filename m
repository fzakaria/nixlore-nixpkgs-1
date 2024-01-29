From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 06:45:24 +0000
Message-ID: <283592.rc1469138070@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1469138070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,37 +1,67 @@
> [...]
>    version = "4.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "angband";
>      repo = "angband";
> -    rev = version;
> +    rev = finalAttrs.version;
>      sha256 = "sha256-XH2FUTJJaH5TqV2UD1CKKAXE4CRAb6zfg1UQ79a15k0=";

```suggestion
    hash = "sha256-XH2FUTJJaH5TqV2UD1CKKAXE4CRAb6zfg1UQ79a15k0=";
```
