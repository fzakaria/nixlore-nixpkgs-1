From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspellDicts.*: add licensing information ; aspellDicts.en-science: point sources and homepage to archive.org
Date: Wed, 12 Jun 2024 16:43:46 +0000
Message-ID: <319302.rc1636793862@nixpkgs.nixlore.dev>
In-Reply-To: <319302.patch.78149c773976@nixpkgs.nixlore.dev>
References: <319302@nixpkgs.nixlore.dev> <319302.patch.78149c773976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319302#discussion_r1636793862
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -713,6 +788,12 @@ in rec {
>      fullName = "Polish";
>      filename = "aspell6";
>      sha256 = "0kap4kh6bqbb22ypja1m5z3krc06vv4n0hakiiqmv20anzy42xq1";
> +    meta.license = with lib.licenses; [
> +      gpl2Only
> +      lgpl21Only
> +      mpl11
> +      cc-by-10 # not exactly but close enough

We have the exact license, no reason to be inaccurate.

```suggestion
      cc-by-sa-10
```
