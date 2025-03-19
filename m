From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: init at v17
Date: Wed, 19 Mar 2025 12:27:41 +0000
Message-ID: <384529.rc2003210587@nixpkgs.nixlore.dev>
In-Reply-To: <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev> <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529#discussion_r2003210587
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenvNoCC,
> +  python3,
> +  uglify-js,
> +}:
> +let
> +  version = "17"

```suggestion
  version = "17";
```
