From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Tue, 29 Oct 2024 03:17:05 +0000
Message-ID: <350040.rc1820026551@nixpkgs.nixlore.dev>
In-Reply-To: <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.patch.981f762fefc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1820026551
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpilot/package.nix b/pkgs/by-name/jp/jpilot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v2_0_2";
> +    hash = "sha256-ja/P6kq53C7drEPWemGMV5fB4BktHrbrxL39jLEGhRI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    intltool
> +    pkg-config

```suggestion
    pkg-config
    wrapGAppsHook3
```
