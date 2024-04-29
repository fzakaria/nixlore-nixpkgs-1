From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Mon, 29 Apr 2024 00:05:18 +0000
Message-ID: <292468.c2081708466@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081708466
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be mildly acceptable for editorconfig, but LSP? It is many orders of magnitude bigger.

If you read the comments above, you will know lsp diagnostics' could be run as a standalone tooling. A single exe with even smaller closure size than `nix-instantiate`.
