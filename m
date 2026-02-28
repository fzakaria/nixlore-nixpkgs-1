From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 28 Feb 2026 22:11:57 +0000
Message-ID: <384728.rc2867955324@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.41aa2a6e4b82@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.41aa2a6e4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2867955324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hlsdk-portable/package.nix b/pkgs/by-name/hl/hlsdk-portable/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  wafHook,
> +  python3Packages,

```suggestion
  python3,
```
