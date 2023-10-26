From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: unstable-2023-01-17 -> unstable-2023-05-30
Date: Thu, 26 Oct 2023 02:01:49 +0000
Message-ID: <262049.rc1372488600@nixpkgs.nixlore.dev>
In-Reply-To: <262049@nixpkgs.nixlore.dev>
References: <262049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262049#discussion_r1372488600
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk-packages/default.nix b/pkgs/data/themes/tokyo-night-gtk-packages/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    storm-bl-lb = base { tkIcon = ""; tkTheme = "Storm-BL-LB"; };
> +  };
> +
> +  base = {
> +    tkIcon ? ""
> +  , tkTheme ? ""
> +  }: stdenvNoCC.mkDerivation (finalAttrs: {
> +    pname = "tokyo-night-gtk-packages" + (

```suggestion
    pname = "tokyo-night-gtk" + (
```

add a `-full` suffix when it's all
