From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdfried: init at 0.12.1
Date: Fri, 23 May 2025 19:10:34 +0000
Message-ID: <410180.rc2105266064@nixpkgs.nixlore.dev>
In-Reply-To: <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
References: <410180@nixpkgs.nixlore.dev> <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410180#discussion_r2105266064
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "Markdown viewer TUI for the terminal, with big text and image rendering";
> +    homepage = "https://github.com/benjajaja/mdfried";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ benjajaja ];
> +    platforms = lib.platforms.unix;
> +    mainProgram = "mdfried";
> +  };
> +}

```suggestion
})
```
