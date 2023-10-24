From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.pygls: 1.0.2 -> 1.1.1
Date: Tue, 24 Oct 2023 02:10:38 +0000
Message-ID: <262733.c1776387925@nixpkgs.nixlore.dev>
In-Reply-To: <262733@nixpkgs.nixlore.dev>
References: <262733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262733#issuecomment-1776387925
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262733` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- cmake-language-server
- cmake-language-server.dist
- python310Packages.jedi-language-server
- python310Packages.jedi-language-server.dist
- python311Packages.jedi-language-server
- python311Packages.jedi-language-server.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd

  8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python310Packages.pygls
- python310Packages.pygls.dist
- python311Packages.pygls
- python311Packages.pygls.dist
- ruff-lsp
- ruff-lsp.dist
