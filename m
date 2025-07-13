From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 19:18:55 +0000
Message-ID: <423837.rc2203498881@nixpkgs.nixlore.dev>
In-Reply-To: <423837.rc2203437652@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev> <423837.rc2203437652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#discussion_r2203498881
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>        })
>      ]
>      ++ lib.optional withSharewareData (fetchzip {
> -      url = "http://icculus.org/rott/share/1rott13.zip";
> +      url = "https://icculus.org/rott/share/1rott13.zip";
>        hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
>        stripRoot = false;
>      });

There are a few of them, which made the verificaiton testing process painful, sorry about that. That became a little bit off a mess. I probably shouldn't have touched optional/conditional dependencies.
