From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: init at 1.0.0
Date: Sat, 23 Mar 2024 16:58:15 +0000
Message-ID: <296682.rc1536661858@nixpkgs.nixlore.dev>
In-Reply-To: <296682@nixpkgs.nixlore.dev>
References: <296682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296682#discussion_r1536661858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    substituteInPlace $configFile \
> +        --replace 'FontSize=9' 'FontSize=${fontSize}'
> +
> +    ${lib.optionalString (background != null) ''
> +      substituteInPlace $configFile \
> +      --replace 'Background="backgrounds/wall.jpg"' 'Background="${background}"'
> +      substituteInPlace $configFile \

```suggestion
      --replace 'Background="backgrounds/wall.jpg"' 'Background="${background}"' \
```
