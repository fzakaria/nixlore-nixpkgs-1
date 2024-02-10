From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Sat, 10 Feb 2024 16:12:31 +0000
Message-ID: <284617.rc1485185394@nixpkgs.nixlore.dev>
In-Reply-To: <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1485185394
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      ) themeVariants'
> +    }
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Recolors of the original Afterglow Cursors";

It would be nice to have the "x-cursor theme" keyword in the description somehow, so people can know exactly what this is without having to inspect the source or the upstream repo.

```suggestion
    description = "A recoloring of the Afterglow Cursors x-cursor theme";
```
