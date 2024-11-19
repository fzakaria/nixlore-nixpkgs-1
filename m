From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Tue, 19 Nov 2024 12:55:28 +0000
Message-ID: <357237.rc1848310799@nixpkgs.nixlore.dev>
In-Reply-To: <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1848310799
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +      in Rust. It is inspired by the neovim telescope plugin and is designed
> +      to be fast, efficient, simple to use and easily extensible. It is built
> +      on top of tokio, ratatui and the nucleo matcher used by the helix editor.
> +    '';
> +    homepage = "https://github.com/alexpasmantier/television";
> +    license = lib.licenses.mit;
> +    mainProgram = "tv";
> +    maintainers = with lib.maintainers; [ louis-thevenet ];

```suggestion
    maintainers = with lib.maintainers; [
      louis-thevenet
      getchoo
    ];
```
Feel free to add me here as well :)
