From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Sat, 29 Mar 2025 03:52:29 +0000
Message-ID: <391730.c2763073825@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2763073825
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting a similar issue here using Nix on darwin. I have `copilot-language-server` installed via nixpkgs. There should be an option to specify the LSP binary path, otherwise, download the LSP.
> 
> ```
> 2025-03-29 04:56:59.306 [1] [INFO]: current version of copilot-language-server is not downloaded, downloading
> 2025-03-29 04:56:52.310 [2] [ERROR]: Failed to create directory: /nix/store/6nqwd3d7fxxxlhmi6smy6lkfq2xqfg21-vim-pack-dir/pack/myNeovimPackages/start/copilot.lua/copilot/darwin-arm64
> ```

Could you try running `nix run github:arunoruto/flake#copilot-language-server-fhs -L -- --version`? If questiond pop up, just say no to all of them.

And that problem sounds more of a neovim/mason problem?
