From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-system-clipboard: 0.7.0 -> 0.8.0
Date: Wed, 23 Oct 2024 14:02:17 +0000
Message-ID: <347495.rc1812844886@nixpkgs.nixlore.dev>
In-Reply-To: <347495.patch.696b12cff44e@nixpkgs.nixlore.dev>
References: <347495@nixpkgs.nixlore.dev> <347495.patch.696b12cff44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347495#discussion_r1812844886
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-system-clipboard/default.nix b/pkgs/shells/zsh/zsh-system-clipboard/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "kutsan";
>      repo = "zsh-system-clipboard";
>      rev = "v${version}";
> -    sha256 = "09lqav1mz5zajklr3xa0iaivhpykv3azkjb7yj9wyp0hq3vymp8i";
> +    sha256 = "VWTEJGudlQlNwLOUfpo0fvh0MyA2DqV+aieNPx/WzSI=";

```suggestion
    hash = "";
```
It is encouraged to use `hash` instead of `sha256`.
