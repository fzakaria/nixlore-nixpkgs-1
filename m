From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Wed, 25 Sep 2024 13:36:09 +0000
Message-ID: <343184.c2374110816@nixpkgs.nixlore.dev>
In-Reply-To: <343184@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#issuecomment-2374110816
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343184` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lsp-ai
```
exporting https://github.com/maxxnino/tree-sitter-zig (rev 7c5a29b721d409be8842017351bf007d7e384401) into /nix/store/5b5ba6dhbhyqd0y3i24x5lspcnrlnq6k-tree-sitter>
Initialized empty Git repository in /nix/store/5b5ba6dhbhyqd0y3i24x5lspcnrlnq6k-tree-sitter-zig-7c5a29b/.git/
fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
Unable to checkout 7c5a29b721d409be8842017351bf007d7e384401 from https://github.com/maxxnino/tree-sitter-zig.
```
