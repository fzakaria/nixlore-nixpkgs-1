From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2024-06-11 -> 2024-06-24
Date: Mon, 24 Jun 2024 12:52:52 +0000
Message-ID: <320489.r2135722523@nixpkgs.nixlore.dev>
In-Reply-To: <320489@nixpkgs.nixlore.dev>
References: <320489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320489#pullrequestreview-2135722523
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM. Tested in neovim/coc.nvim and it works.

The test also fails for me, but it seems to be failing for quite a while on master. Shouldn't the CI or `nixpkgs-review` catch it? Bisected to the first bad commit 45d1b8f9f8d38c27266f84776e664e1fb0306c28 (#308499). cc @Kranzes

---

Result of `nixpkgs-review pr 320489` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- ra-multiplex
- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.rust-lang.rust-analyzer
