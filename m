From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 28 Feb 2026 22:11:45 +0000
Message-ID: <384728.rc2867955065@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.41aa2a6e4b82@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.41aa2a6e4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2867955065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hlsdk-portable/package.nix b/pkgs/by-name/hl/hlsdk-portable/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "hlsdk-portable";
> +    fetchSubmodules = true;
> +    rev = "afe7d33e15c75fa61fc5a8e287bc484146e7c377";
> +    hash = "sha256-lR5otfTur9yRcyAt/NkcCIYcqsMg2QQ+EdkA8o18vA0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python3Packages.python

```suggestion
    python3
```
