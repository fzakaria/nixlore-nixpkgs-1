From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitile: init at 0.4.0
Date: Wed, 05 Nov 2025 03:42:48 +0000
Message-ID: <391979.rc2492790019@nixpkgs.nixlore.dev>
In-Reply-To: <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev> <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979#discussion_r2492790019
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitile/package.nix b/pkgs/by-name/gi/gitile/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +         --prefix GUILE_LOAD_COMPILED_PATH : $out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH
> +  '';
> +
> +  meta = {
> +    homepage = "https://git.lepiller.eu/gitile";
> +    description = "Git forge written in Guile";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [abbe];

```suggestion
    maintainers = with lib.maintainers; [ abbe ];
```
