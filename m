From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: init at 1.6.1
Date: Mon, 04 Nov 2024 13:29:39 +0000
Message-ID: <350284.rc1827734543@nixpkgs.nixlore.dev>
In-Reply-To: <350284.patch.33139a9c81a1@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev> <350284.patch.33139a9c81a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284#discussion_r1827734543
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cargoHash = "sha256-EpwgvaunShETZqH7v3Dux60pGLeBOtBZhpbDi7Eows4=";
> +
> +  nativeBuildInputs = [
> +    cairo
> +    pango
> +    pkg-config
> +    blueprint-compiler

```suggestion
    blueprint-compiler
    wrapGAppsHook4
```
