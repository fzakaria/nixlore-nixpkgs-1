From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: 2018-04-05 -> 0.0.7-unstable-2025-01-13
Date: Sat, 18 Jan 2025 18:19:24 +0000
Message-ID: <374840.rc1921124077@nixpkgs.nixlore.dev>
In-Reply-To: <374840.patch.bbfef7c059b6@nixpkgs.nixlore.dev>
References: <374840@nixpkgs.nixlore.dev> <374840.patch.bbfef7c059b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374840#discussion_r1921124077
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "wcc-unstable";
> -  version = "2018-04-05";
> +  version = "2024-01-13";

Wrong year (should be 2025 now), and this doesn't follow our unstable versioning guidelines: https://github.com/NixOS/nixpkgs/blob/d37c24666dc05cdf1e9b76ea4437e3f222c7f944/pkgs/README.md#versioning

```suggestion
  pname = "wcc";
  version = "0.0.7-unstable-2025-01-13";
```
