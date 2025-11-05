From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitile: init at 0.4.0
Date: Wed, 05 Nov 2025 03:43:12 +0000
Message-ID: <391979.rc2492790741@nixpkgs.nixlore.dev>
In-Reply-To: <391979.patch.c006881ffd3f@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev> <391979.patch.c006881ffd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979#discussion_r2492790741
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-syntax-highlight/package.nix b/pkgs/by-name/gu/guile-syntax-highlight/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://dthompson.us/projects/guile-syntax-highlight.html";
> +    description = "General purpose syntax highlighting for Guile";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [abbe];
> +    platforms = guile.meta.platforms;
> +  };

```suggestion
  meta = {
    homepage = "https://dthompson.us/projects/guile-syntax-highlight.html";
    description = "General purpose syntax highlighting for Guile";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ abbe ];
    platforms = guile.meta.platforms;
  };
```
