From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lurk: add aarch64-linux support
Date: Sat, 07 Dec 2024 22:29:59 +0000
Message-ID: <362757.rc1874573861@nixpkgs.nixlore.dev>
In-Reply-To: <362757.patch.7a01f8767a48@nixpkgs.nixlore.dev>
References: <362757@nixpkgs.nixlore.dev> <362757.patch.7a01f8767a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362757#discussion_r1874573861
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
> @@ -10,8 +10,8 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "jakwai01";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "lurk";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
Nit. See https://github.com/NixOS/nixpkgs/pull/355973
