From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hellmaker: init 0-unstable-2023-03-18
Date: Sat, 25 May 2024 14:13:09 +0000
Message-ID: <314583.rc1614694499@nixpkgs.nixlore.dev>
In-Reply-To: <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
References: <314583@nixpkgs.nixlore.dev> <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314583#discussion_r1614694499
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hell-maker";
> +  version = "unstable-2023-03-18";

```suggestion
  version = "unstable-2023-03-18";
```
Recently unstable version also includes last stable tag.

~~As I see now there is no release, so nevermind.~~

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
