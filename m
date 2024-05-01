From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.10.7 -> 0.11.0
Date: Wed, 01 May 2024 07:45:49 +0000
Message-ID: <307972.rc1585984986@nixpkgs.nixlore.dev>
In-Reply-To: <307972.patch.3bb27c8c067d@nixpkgs.nixlore.dev>
References: <307972@nixpkgs.nixlore.dev> <307972.patch.3bb27c8c067d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307972#discussion_r1585984986
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/snapper/default.nix b/pkgs/tools/misc/snapper/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "0.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "openSUSE";
>      repo = "snapper";
>      rev = "v${version}";
> -    sha256 = "sha256-ELhWVimZWKaHL/PK7HtALKCTmzjcZN2ScDS0yOX3lVs=";
> +    sha256 = "sha256-7FwjVk3kkC/suJ13BIEEfIswsPBYhdQI1IuPvNcXi4A=";

```suggestion
    hash = "sha256-7FwjVk3kkC/suJ13BIEEfIswsPBYhdQI1IuPvNcXi4A=";
```
