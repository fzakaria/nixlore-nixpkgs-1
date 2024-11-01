From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 09:27:35 +0000
Message-ID: <330996.rc1825627110@nixpkgs.nixlore.dev>
In-Reply-To: <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825627110
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = with lib; {
> +    description = "LSP implementation for the fish shell language";
> +    homepage = "https://github.com/ndonfris/fish-lsp";
> +    license = licenses.mit;
> +    mainProgram = "fish-lsp";
> +    maintainers = with maintainers; [ petertriho ];
> +    platforms = platforms.unix;
> +  };

nit:
```suggestion
  meta = {
    description = "LSP implementation for the fish shell language";
    homepage = "https://github.com/ndonfris/fish-lsp";
    license = lib.licenses.mit;
    mainProgram = "fish-lsp";
    maintainers = with lib.maintainers; [ petertriho ];
    platforms = lib.platforms.unix;
  };
```
