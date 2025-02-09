From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Sun, 09 Feb 2025 21:50:57 +0000
Message-ID: <380725.rc1948247725@nixpkgs.nixlore.dev>
In-Reply-To: <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev> <380725.patch.d6f2566ca967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#discussion_r1948247725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safestringlib/package.nix b/pkgs/by-name/sa/safestringlib/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  stdenv,
> +  cmake,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
Is `rec` actually needed here ?
