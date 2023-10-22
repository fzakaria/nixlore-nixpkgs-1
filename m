From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Sun, 22 Oct 2023 21:22:49 +0000
Message-ID: <262602.c1774202522@nixpkgs.nixlore.dev>
In-Reply-To: <262602@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#issuecomment-1774202522
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting a FOD hash mismatch:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/1afywf0h7116v2m619jw5f2lw4y4h518-source.drv':
>          specified: sha256-jVWZ0eOivDnpyo6BYef40tnl8roRbfXhA4eZ/Sx0VbU=
>             got:    sha256-EGgYOU6y23ULjnMGNjYhgF0JMPgvRuQ4UOWqwJxhBpU=
> error: 1 dependencies of derivation '/nix/store/33bx9iz77xgprj4qp5gjsj3f3484ks4y-asm-lsp-0.4.2-vendor.tar.gz.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/c999jv5r7a4xndyxhj5sn4kq76hbdm6h-asm-lsp-0.4.2.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/40xmrv47rghvavlxz394wwk38977j6i3-review-shell.drv' failed to build
> ```

~~ah I forgot to update the hash for 0.4.2 probably, lemme check~~

fixed
