From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2024-04-29 -> 2024-06-03
Date: Tue, 04 Jun 2024 14:55:08 +0000
Message-ID: <317211.c2147747615@nixpkgs.nixlore.dev>
In-Reply-To: <317211@nixpkgs.nixlore.dev>
References: <317211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317211#issuecomment-2147747615
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 317211` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- ra-multiplex
- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.rust-lang.rust-analyzer

> cannot be built because it requires rustc 1.78 or newer, while the currently active rustc version is 1.77.2
