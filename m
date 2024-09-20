From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: 24.3.3-1 -> 24.8.1-0
Date: Fri, 20 Sep 2024 15:19:46 +0000
Message-ID: <340777.rc1768807699@nixpkgs.nixlore.dev>
In-Reply-To: <340777.patch.bde8bfd131bb@nixpkgs.nixlore.dev>
References: <340777@nixpkgs.nixlore.dev> <340777.patch.bde8bfd131bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340777#discussion_r1768807699
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
> @@ -1,30 +1,35 @@
> [...]
> -, undmg
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  appimageTools,
> +  undmg,
> +  copyDesktopItems,

Unused import.
```suggestion
```
