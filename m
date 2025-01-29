From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags-lsp: init at 0.6.1
Date: Wed, 29 Jan 2025 13:43:01 +0000
Message-ID: <377695.rc1933903970@nixpkgs.nixlore.dev>
In-Reply-To: <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev> <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695#discussion_r1933903970
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +  makeWrapper,
> +  universal-ctags,
> +}:
> +buildGoModule rec {
> +  name = "ctags-lsp";

```suggestion
  pname = "ctags-lsp";
```
