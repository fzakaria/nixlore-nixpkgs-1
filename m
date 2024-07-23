From: "SoraTenshi" <SoraTenshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Tue, 23 Jul 2024 22:17:35 +0000
Message-ID: <326675.rc1688785382@nixpkgs.nixlore.dev>
In-Reply-To: <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev> <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#discussion_r1688785382
X-GitHub-Login: SoraTenshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -15,45 +19,107 @@ let
> [...]
> +    "pink"
> +    "purple"
> +    "red"
> +    "teal"
> +    "yellow"
> +    "all"
> +  ];
> +  tweakVersionList = [

```suggestion
  tweakVariantsList = [
```

for sake of simplicity, i would change this to also use `Variants`
