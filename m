From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: updated the 11-15-2023
Date: Wed, 15 Nov 2023 22:50:53 +0000
Message-ID: <267226.rc1394949814@nixpkgs.nixlore.dev>
In-Reply-To: <267226.rc1394890101@nixpkgs.nixlore.dev>
References: <267226@nixpkgs.nixlore.dev> <267226.rc1394890101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267226#discussion_r1394949814
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -2121,12 +2121,12 @@
> [...]
> -    version = "0.0.0+rev=5f928f4";
> +    version = "0.0.0+rev=9fe5aea";
>      src = fetchFromGitHub {
>        owner = "derekstride";
>        repo = "tree-sitter-sql";
> -      rev = "5f928f404d2aa024abce8657778fc10c03f1511f";
> -      hash = "sha256-7W6vuaZjDZgoaxJexPPBjJZlutlTT+hTFL1dq9k2NSo=";
> +      rev = "9fe5aeaa8d58d00cc31c20a3ae923ae695ce2ce7";

still pointing to 9fe5
latest is d8fffdf
```
commit d8fffdf0902bf55994fd2e8a0a46e221ca988589 (origin/gh-pages)
Author: matthias-Q <matthias-Q@users.noreply.github.com>
Date:   Wed Nov 15 13:59:32 2023 +0000

    deploy: d234688b2414990dbd97d4a046331f37af111666

commit 9fe5aeaa8d58d00cc31c20a3ae923ae695ce2ce7
Author: DerekStride <DerekStride@users.noreply.github.com>
Date:   Mon Nov 13 21:03:28 2023 +0000

    deploy: b7148b32c2fb87e1cf46baad439e567586464b5a
```
