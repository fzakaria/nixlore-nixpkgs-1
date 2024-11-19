From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Tue, 19 Nov 2024 12:49:36 +0000
Message-ID: <357237.rc1848302501@nixpkgs.nixlore.dev>
In-Reply-To: <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1848302501
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "Television is a blazingly fast general purpose fuzzy finder";
> +    longDescription = ''
> +      Television is a blazingly fast general purpose fuzzy finder TUI written
> +      in Rust. It is inspired by the neovim telescope plugin and is designed
> +      to be fast, efficient, simple to use and easily extensible. It is built
> +      on top of tokio, ratatui and the nucleo matcher used by the helix editor.
> +    '';
> +    homepage = "https://github.com/alexpasmantier/television";

```suggestion
    homepage = "https://github.com/alexpasmantier/television";
    changelog = "https://github.com/alexpasmantier/television/releases/tag/${version}";
```
