From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags-lsp: init at 0.6.1
Date: Wed, 29 Jan 2025 13:38:52 +0000
Message-ID: <377695.rc1933897752@nixpkgs.nixlore.dev>
In-Reply-To: <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev> <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695#discussion_r1933897752
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LSP implementation using universal-ctags as backend";
> +    homepage = "https://github.com/netmute/ctags-lsp";
> +    license = licenses.mit;
> +    mainProgram = "ctags-lsp";
> +    maintainers = with maintainers; [ voronind ];
> +  };

```suggestion
  meta = {
    description = "LSP implementation using universal-ctags as backend";
    homepage = "https://github.com/netmute/ctags-lsp";
    changelog = "https://github.com/netmute/ctags-lsp/releases/tag/v${version}";
    license = lib.licenses.mit;
    mainProgram = "ctags-lsp";
    maintainers = with lib.maintainers; [ voronind ];
  };
```
