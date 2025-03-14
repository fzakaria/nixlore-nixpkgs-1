From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-03-14
Date: Fri, 14 Mar 2025 14:14:10 +0000
Message-ID: <389835.c2724827523@nixpkgs.nixlore.dev>
In-Reply-To: <389835@nixpkgs.nixlore.dev>
References: <389835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389835#issuecomment-2724827523
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `vim-isort` change, for now. 

Current failure:

https://github.com/fisadev/vim-isort/commit/da580e2a8563a3f665b4dc41bb8d76cdb1a0c384 introduced relative import
```bash
> patching script interpreter paths in /nix/store/dicqaaz4a9519scsl8s5xiwg1p65d1g3-vimplugin-vim-isort-2025-03-12
┃        > ERROR: noBrokenSymlinks: the symlink /nix/store/dicqaaz4a9519scsl8s5xiwg1p65d1g3-vimplugin-vim-isort-2025-03-12/plugin/python_vimisort.vim points to a missing target: /nix/store/dicqaaz4a9519scsl8s5xiwg1p65d1g3-vimpl…
┃        > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```
