From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2.3
Date: Thu, 17 Apr 2025 10:47:15 +0000
Message-ID: <399386.rc2048700599@nixpkgs.nixlore.dev>
In-Reply-To: <399386.patch.1ed75eb022ca@nixpkgs.nixlore.dev>
References: <399386@nixpkgs.nixlore.dev> <399386.patch.1ed75eb022ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399386#discussion_r2048700599
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -31,17 +31,17 @@ assert stdenv.hostPlatform.isDarwin -> !x11Support;
> [...]
> +  version = "2.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "espanso";
>      repo = "espanso";
> -    rev = "8daadcc949c35a7b7aa20b7f544fdcff83e2c5f7";
> -    hash = "sha256-4MArENBmX6tDVLZE1O8cuJe7A0R+sLZoxBkDvIwIVZ4=";
> +    rev = "1b050eacd053c560ae3e7eb022a0525c83ce7b17";

```suggestion
    tag = "v${finalAttrs.version}";
```
