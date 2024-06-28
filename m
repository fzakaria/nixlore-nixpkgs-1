From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-icons: init at 5.0
Date: Fri, 28 Jun 2024 14:32:58 +0000
Message-ID: <322645.rc1658851721@nixpkgs.nixlore.dev>
In-Reply-To: <322645.patch.92f973586453@nixpkgs.nixlore.dev>
References: <322645@nixpkgs.nixlore.dev> <322645.patch.92f973586453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322645#discussion_r1658851721
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Icon pack for linux";
> +    homepage = "https://github.com/darkomarko42/Marwaita-Icons";
> +    license = [ lib.licenses.gpl3Only ];

```suggestion
    license = lib.licenses.gpl3Only;
```
