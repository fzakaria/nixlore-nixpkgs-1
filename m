From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zinit: refactor and modernize; fix {manpage,_zinit} not found;
Date: Sun, 08 Dec 2024 11:46:02 +0000
Message-ID: <358234.rc1874771408@nixpkgs.nixlore.dev>
In-Reply-To: <358234.patch.d8401b9b18e3@nixpkgs.nixlore.dev>
References: <358234@nixpkgs.nixlore.dev> <358234.patch.d8401b9b18e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358234#discussion_r1874771408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -1,48 +1,70 @@
> [...]
> +    # Autocompletion
>      installShellCompletion --zsh _zinit
>  
> -    #TODO:Zplugin-module files
> -    # find zmodules/ -type d -exec install -dm 755 "{}" "$outdir/{}" \;
> -    # find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;
> +    # Manpage
> +    mkdir -p ${placeholder "man"}/share/man/man{1..9}

```suggestion
```

(Not needed)?
