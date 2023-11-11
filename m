From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppl: fix build with clang 16
Date: Sat, 11 Nov 2023 15:42:08 +0000
Message-ID: <266753.c1806847763@nixpkgs.nixlore.dev>
In-Reply-To: <266753@nixpkgs.nixlore.dev>
References: <266753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266753#issuecomment-1806847763
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266753` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- framac

  11 packages built:

- cloogppl
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ppl
- python310Packages.pplpy
- python310Packages.pplpy.dist
- python310Packages.pplpy.doc
- python311Packages.pplpy
- python311Packages.pplpy.dist
- python311Packages.pplpy.doc
