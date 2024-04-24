From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Wed, 24 Apr 2024 15:44:54 +0000
Message-ID: <306548.rc1578121559@nixpkgs.nixlore.dev>
In-Reply-To: <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1578121559
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -58,20 +54,19 @@ stdenv.mkDerivation rec {
> [...]
> +    vala
> +    libmicrodns
> +    desktop-file-utils # for update-desktop-database
> +    shared-mime-info # for update-mime-database
>    ];
>  
>    postPatch = ''
>      patchShebangs build-aux/meson/postinstall.py

```suggestion
    patchShebangs --build build-aux/meson/postinstall.py
```
