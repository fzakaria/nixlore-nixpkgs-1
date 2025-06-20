From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Fri, 20 Jun 2025 06:34:25 +0000
Message-ID: <418336.c2989949165@nixpkgs.nixlore.dev>
In-Reply-To: <418336@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#issuecomment-2989949165
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about the binary name for this package.
The official name is `vscode-json-languageserver`, but the hyphenated version `vscode-json-language-server` is commonly used by other tools (e.g., [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [vscode-language-servers-extracted](https://github.com/hrsh7th/vscode-langservers-extracted)). Should we add a symlink for better compatibility?
