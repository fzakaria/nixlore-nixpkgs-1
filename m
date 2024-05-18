From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: init at 8.0.0
Date: Sat, 18 May 2024 14:41:47 +0000
Message-ID: <312665.rc1605800294@nixpkgs.nixlore.dev>
In-Reply-To: <312665.r2064770106@nixpkgs.nixlore.dev>
References: <312665@nixpkgs.nixlore.dev> <312665.r2064770106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312665#discussion_r1605800294
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier/package.nix b/pkgs/by-name/ca/catppuccinifier/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      icon = "catppuccinifier";
> +      comment = "Apply catppuccin flavors to your wallpapers";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Apply catppuccin flavors to your wallpapers";
> +    homepage = "https://github.com/lighttigerXIV/catppuccinifier";

```suggestion
    homepage = "https://github.com/lighttigerXIV/catppuccinifier";
    licenses = lib.licenses.mit;
```
