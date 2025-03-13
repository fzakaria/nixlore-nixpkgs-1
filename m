From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stratisd: 3.7.3 -> 3.8.0
Date: Thu, 13 Mar 2025 04:39:49 +0000
Message-ID: <389415.rc1992778111@nixpkgs.nixlore.dev>
In-Reply-To: <389415.patch.6b73c05fa43f@nixpkgs.nixlore.dev>
References: <389415@nixpkgs.nixlore.dev> <389415.patch.6b73c05fa43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389415#discussion_r1992778111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stratisd/package.nix b/pkgs/by-name/st/stratisd/package.nix
> @@ -29,18 +29,18 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "stratisd";
> -  version = "3.7.3";
> +  version = "3.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "stratis-storage";
>      repo = pname;

```suggestion
    repo = "stratisd";
```
https://github.com/NixOS/nixpkgs/issues/277994
