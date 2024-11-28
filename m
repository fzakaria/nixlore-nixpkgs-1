From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autowrapRuntimeDeps' to append
Date: Thu, 28 Nov 2024 00:38:45 +0000
Message-ID: <358587.c2505051892@nixpkgs.nixlore.dev>
In-Reply-To: <358587@nixpkgs.nixlore.dev>
References: <358587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358587#issuecomment-2505051892
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the test `nix-build -A neovim.tests.autowrap_runtime_deps` now passes. the neovim used in the test `nix-build -A neovim.tests.nvim_with_runtimeDeps ` correctly wraps xxd when installing the plugin `pkgs.vimPlugins.hex-nvim` with `autowrapRuntimeDeps = true;`.
> 
> Feel free to test it out thought it wont do much without updated plugins. The candidates could be:
> 
>     * sniprun
> 
>     * every lsp plugin, schemastore to include yamlls for instance (but can it work with others).
> 
> 
> Feel free to complete the list.

Did you want us to add runtimeDeps to the packages in this PR or just add notes about other possible updates?
