From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: 1.10.0 -> 1.12.0
Date: Sat, 18 Oct 2025 00:47:37 +0000
Message-ID: <395973.rc2441485503@nixpkgs.nixlore.dev>
In-Reply-To: <395973.patch.e8b5367aa9b0@nixpkgs.nixlore.dev>
References: <395973@nixpkgs.nixlore.dev> <395973.patch.e8b5367aa9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395973#discussion_r2441485503
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
> @@ -10,28 +10,22 @@
> [...]
> -      url = "https://codeberg.org/LazyT/ubpm/commit/f18841d6473cab9aa2a9d4c02392b8e103245ef6.diff";
> -      hash = "sha256-lgXWu8PUUCt66btj6hVgOFXz3U1BJM3ataSo1MpHkfU=";
> -    })
> -  ];
> -
>    preConfigure = ''
>      cd ./sources/
>    '';

```suggestion
  sourceRoot = "${finalAttrs.src.name}/sources";
```
