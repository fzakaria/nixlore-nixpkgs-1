From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Mon, 22 Jul 2024 15:26:53 +0000
Message-ID: <324665.rc1686741673@nixpkgs.nixlore.dev>
In-Reply-To: <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1686741673
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    buildPackages,
> +  pkgs,
>    pkgsCross,
>    rustPlatform,
>    stdenv,

```suggestion
  stdenv,
  glibcLocales,
```
