From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Mon, 13 Jan 2025 18:44:42 +0000
Message-ID: <373090.rc1913654710@nixpkgs.nixlore.dev>
In-Reply-To: <373090.rc1912945949@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.rc1912945949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1913654710
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3772,10 +3779,12 @@
>    "what-if-your-favourite-vim-plugin-isnt-already-packaged": [
>      "index.html#what-if-your-favourite-vim-plugin-isnt-already-packaged"
>    ],
> -  "vim-plugin-specificities": [
> -    "index.html#vim-plugin-specificities"
> +  "neovim-plugin-specificities": [
> +    "index.html#neovim-plugin-specificities",
> +    "neovim-plugin-specificities#vim-plugin-specificities"

Thanks for the feedback! And sorry that the experience was frustrating. Good point about input validation! The format is [documented in the source code for the tool dealing with it](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/#design-considerations), but it sounds reasonable to indeed document it in place. `rename` and `move` are different because the ultimate goal is to be able to change the page to where content is rendered, which is not implemented yet.
