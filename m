From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Sun, 05 May 2024 15:44:46 +0000
Message-ID: <286267.rc1590344179@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1590344179
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/21.nix b/pkgs/development/compilers/openjdk/21.nix
> @@ -29,7 +29,7 @@ let
>        owner = "openjdk";
>        repo = "jdk${version.feature}u";
>        rev = "jdk-${version.feature}${version.interim}+${version.build}";
> -      hash = "sha256-fA8nRWBuTL87S8mwapmNfCPPQoI2aKHjbHJ6PDN3khs=";
> +      hash = "sha256-Qoaf4drhhhy11SD+3FBcKQ1jWSlwODD76z+wYONBHfo=";

```suggestion
      hash = "sha256-zRN16lrc5gtDlTVIQJRRx103w/VbRkatCLeEc9AXWPE=";
```
Hash changed upstream ?

Also commit title should be 

openjdk: 21+35 -> 21.0.3+9
