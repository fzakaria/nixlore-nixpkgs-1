From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 10:05:28 +0000
Message-ID: <424180.rc2209875176@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2209875176
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -182,53 +181,37 @@ the Agda package set is small and can (still) be maintained by hand.
> [...]
> -Here is an example skeleton derivation for iowa-stdlib:
> -
> -```nix
> -mkDerivation {
> -  version = "1.5.0";
> -  pname = "iowa-stdlib";
>  
> +mkDerivation rec {

`rec` does not seem to be necessary here.
```suggestion
mkDerivation {
```
