From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seppo: init at 0-unstable-2025-06-03
Date: Mon, 09 Jun 2025 21:46:34 +0000
Message-ID: <414848.rc2136558910@nixpkgs.nixlore.dev>
In-Reply-To: <414848.patch.1c5e7b668417@nixpkgs.nixlore.dev>
References: <414848@nixpkgs.nixlore.dev> <414848.patch.1c5e7b668417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414848#discussion_r2136558910
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "seppo";
> +    repo = "seppo";
> +    rev = "33ae3e9f61d596fb91d3ab1a91fc26ae80981a93";
> +    hash = "sha256-tOIIfYBLcZqQzoPxAVkE8RGX0sugUmDGpxIhIZ5Wy+w=";
> +  };
> +
> +  GIT_SHA = seppo.src.rev;

```suggestion
  env.GIT_SHA = seppo.src.rev;
```
is probably what you're looking for?
