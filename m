From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.llama-vim: init at 2025-01-24
Date: Fri, 24 Jan 2025 10:30:46 +0000
Message-ID: <376352.c2612193184@nixpkgs.nixlore.dev>
In-Reply-To: <376352@nixpkgs.nixlore.dev>
References: <376352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376352#issuecomment-2612193184
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to follow the guide [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md) and unsure why the generated.nix file has not been updated by running:
> 
> ```
> nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "ggml-org/llama.vim"'
> ```

Maybe you are on an older nix channel.
Try `nix run .#vimPluginsUpdater -- --add ...`.
