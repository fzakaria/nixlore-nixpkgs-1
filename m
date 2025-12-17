From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter: remove C++ support for external scanners
Date: Wed, 17 Dec 2025 18:54:41 +0000
Message-ID: <415851.c3666720797@nixpkgs.nixlore.dev>
In-Reply-To: <415851@nixpkgs.nixlore.dev>
References: <415851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415851#issuecomment-3666720797
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vue (ikatyang/tree-sitter-vue/91fe2754796cd8fba5f229505a23fa08f3546c06), still exists in current release.

https://github.com/tree-sitter-grammars/tree-sitter-vue is a fork of this one, and is the Vue grammar nvim-treesitter uses. The forked version no longer has the C++ scanner!

~~Same with https://github.com/tree-sitter-grammars/tree-sitter-yaml, also a fork of the original and no more C++ scanner.~~ **Edit:** Looks like this one has already happened in #441864!

That makes updating the HCL grammar and updating Neorg _upstream_ the remaining issues?
