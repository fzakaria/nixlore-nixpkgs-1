From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] luaPackages, vimPlugins: update on 2024-10-24
Date: Tue, 22 Oct 2024 19:22:36 +0000
Message-ID: <350532.c2430070025@nixpkgs.nixlore.dev>
In-Reply-To: <350532@nixpkgs.nixlore.dev>
References: <350532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350532#issuecomment-2430070025
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim-tabby failure: 

EDIT: looks like it needs to be tweaked for [v2](https://github.com/TabbyML/vim-tabby/blob/b29c0681569fcc9857ff13835afec2dda9b8d90f/README.md?plain=1#L6-L30). We will handle tabby separately. 

```bash
last 11 log lines:
       > structuredAttrs is enabled
       > Sourcing vim-command-check-hook.sh
       > Using vimCommandCheckHook
       > Sourcing vim-gen-doc-hook
       > Sourcing neovim-require-check-hook.sh
       > Using neovimRequireCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/39akx96l6i8zg2jksghaxis9g9ml0wr5-source
       > source root is source
       > Running phase: patchPhase
       > substitute(): ERROR: file 'autoload/tabby/globals.vim' does not exist
       For full logs, run 'nix log /nix/store/lgqpf040zgasd4a5b7zybpzpr8h9pd3i-vimplugin-vim-tabby-2024-10-17.drv'
