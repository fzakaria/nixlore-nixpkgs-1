From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Mon, 13 Jan 2025 10:08:13 +0000
Message-ID: <373090.rc1912945949@nixpkgs.nixlore.dev>
In-Reply-To: <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1912945949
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

This should probably have been `index.html#vim-plugin-specificities`?

But great to see that @GetPsyched's work is useful to avoid documentation falling apart :smile:
