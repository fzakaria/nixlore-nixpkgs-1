From: "SoraTenshi" <SoraTenshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Tue, 23 Jul 2024 22:17:17 +0000
Message-ID: <326675.rc1688785197@nixpkgs.nixlore.dev>
In-Reply-To: <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev> <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#discussion_r1688785197
X-GitHub-Login: SoraTenshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -6,7 +6,11 @@
>    sassc,
>    gnome-themes-extra,
>    gtk-engine-murrine,
> -  colorVariants ? [] # default: install all icons
> +  colorVariants ? [ ],
> +  sizeVariants ? [ ],
> +  themeVariants ? [ ],
> +  tweakVersions ? [ ],

```suggestion
  tweakVariants ? [ ],
```

for sake of simplicity, i would change this to also use `Variants`
