From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Sat, 30 Mar 2024 17:38:25 +0000
Message-ID: <300157.c2028355012@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#issuecomment-2028355012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this needs to be tested with a darwin stdenv build as well as a darwin freshBootstrapTools.test build

fails building darwin stdenv:

```
error: build of '/nix/store/a4ddqm6sqs649ln5vdsf31s1h1147h39-stdenv-darwin.drv' on 'ssh-ng://nix@darwin03.nix-community.org' failed: output '/nix/store/4z4r0961jyaawfa5510i4i6qikn58zra-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/7n97igbgxzbsfgdkns1vpngjljd37wx5-ncurses-6.4
         /nix/store/c596k316n2rvfwjfdrd7r80fn133zzfd-libedit-20230828-3.1
copying 0 paths...
```
