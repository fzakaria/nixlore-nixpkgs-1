From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-04-09
Date: Thu, 10 Apr 2025 12:58:01 +0000
Message-ID: <397470.c2792684452@nixpkgs.nixlore.dev>
In-Reply-To: <397470@nixpkgs.nixlore.dev>
References: <397470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397470#issuecomment-2792684452
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to have broken with an invalid hash for the `atom-ocaml/tree-sitter-ocamllex` grammar:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/xgz9d28qwwy2rn7bhzsrxlzcvjbhj9gl-source.drv':
>          specified: sha256-eDJRTLYKHcL7yAgFL8vZQh9zp5fBxcZRsWChp8y3Am0=
>             got:    sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=
> error: 1 dependencies of derivation '/nix/store/yp6wfcx0hv29hkxlp9nxxvpc5naj3k5v-ocamllex-grammar-0.0.0+rev=c5cf996.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/8qpacirh4kizcnmnd5fr48qh5lw0ldsa-vimplugin-treesitter-grammar-ocamllex.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/56cyyp8ilnbig4p18pqk3cb8wkmq1av0-vimplugin-plugin-pack.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/0yb1q8lcqkzn2nv0z00nf0mp2xwd1bwr-neovim-0.11.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/s1zzf8gllladzx0zz5df0cs55hgjgixl-nixvim.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/vlblhkbvl0mpscq5sa04190i4nx60nk2-nix-shell-env.drv' failed to build
> ```
> 
> I'm not sure how the hash could change when the source commit hasn't changed… maybe I have done something wrong.

That would have been from the previous bump that included tree-sitter grammars. https://github.com/NixOS/nixpkgs/pull/396080
