From: "bastaynav" <bastaynav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kvantum: unstable-2022-07-04 -> 0-unstable-2024-10-10
Date: Sat, 12 Oct 2024 18:13:51 +0000
Message-ID: <348071.rc1797746417@nixpkgs.nixlore.dev>
In-Reply-To: <348071.patch.8248bb94fa63@nixpkgs.nixlore.dev>
References: <348071@nixpkgs.nixlore.dev> <348071.patch.8248bb94fa63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348071#discussion_r1797746417
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kvantum/default.nix b/pkgs/data/themes/catppuccin-kvantum/default.nix
> @@ -2,37 +2,40 @@
> [...]
>  
>      src = fetchFromGitHub {
>        owner = "catppuccin";
>        repo = "Kvantum";
> -      rev = "d1e174c85311de9715aefc1eba4b8efd6b2730fc";
> -      sha256 = "sha256-IrHo8pnR3u90bq12m7FEXucUF79+iub3I9vgH5h86Lk=";
> +      rev = "bdaa531318d5756cea5674a750a99134dad0bbbc";
> +      sha256 = "sha256-O85y8Gg0l+xQP1eQi9GizuKfLEGePZ3wPdBNR+0V4ZQ=";

```suggestion
      hash = "sha256-O85y8Gg0l+xQP1eQi9GizuKfLEGePZ3wPdBNR+0V4ZQ=";
```
