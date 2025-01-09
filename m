From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Thu, 09 Jan 2025 00:43:21 +0000
Message-ID: <369861.rc1908042388@nixpkgs.nixlore.dev>
In-Reply-To: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev> <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#discussion_r1908042388
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  bash,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
