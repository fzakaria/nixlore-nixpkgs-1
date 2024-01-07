From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxpaint: 0.9.28 -> 0.9.31, refactor
Date: Sun, 07 Jan 2024 20:20:36 +0000
Message-ID: <278761.rc1444066485@nixpkgs.nixlore.dev>
In-Reply-To: <278761.patch.225b3bf66e04@nixpkgs.nixlore.dev>
References: <278761@nixpkgs.nixlore.dev> <278761.patch.225b3bf66e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278761#discussion_r1444066485
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_Pango/package.nix b/pkgs/by-name/sd/SDL2_Pango/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-8SL5ylxi87TuKreC8m2kxlLr8rcmwYYvwkp4vQZ9dkc=";
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook

Does it work with `strictDeps = true;`?

```suggestion
    SDL2
    autoreconfHook
```
