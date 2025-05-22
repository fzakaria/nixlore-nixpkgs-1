From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 22 May 2025 14:25:41 +0000
Message-ID: <350460.rc2102705393@nixpkgs.nixlore.dev>
In-Reply-To: <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r2102705393
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,63 @@
> +{ lib, callPackage, fetchFromGitHub, fetchpatch, pkgs, wrapCDDA, attachPkgs
> +, tiles ? true
> +, debug ? false
> +, useXdgDir ? false
> +, version ? "v0.8.0-unstable-2025-05-17"

```suggestion
, version ? "0.8.0-unstable-2025-05-17"
```
