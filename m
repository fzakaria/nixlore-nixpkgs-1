From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Make it possible to set alternative LS_COLORS
Date: Thu, 13 Mar 2025 11:39:14 +0000
Message-ID: <389316.rc1993339812@nixpkgs.nixlore.dev>
In-Reply-To: <389316.patch.da526877b6fd@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev> <389316.patch.da526877b6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316#discussion_r1993339812
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dircolors-solarized/package.nix b/pkgs/by-name/di/dircolors-solarized/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  stdenv,
> +  unstableGitUpdater,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dircolors-solarized";
> +  version = "52bfa164e4388ee232f6a9235f62e8482e1f1767";



```suggestion
  version = "0-unstable-2025-02-03";
```
