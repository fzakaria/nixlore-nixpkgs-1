From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Sat, 03 Aug 2024 01:21:51 +0000
Message-ID: <328635.rc1702426739@nixpkgs.nixlore.dev>
In-Reply-To: <328635.patch.b26b8512d6a9@nixpkgs.nixlore.dev>
References: <328635@nixpkgs.nixlore.dev> <328635.patch.b26b8512d6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328635#discussion_r1702426739
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, scdoc
> +, nix-update-script
> +}:

```suggestion
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  scdoc,
  nix-update-script,
}:
```
