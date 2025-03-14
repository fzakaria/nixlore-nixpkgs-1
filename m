From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.25.1 -> 0.25.3
Date: Fri, 14 Mar 2025 21:23:57 +0000
Message-ID: <389796.c2725807455@nixpkgs.nixlore.dev>
In-Reply-To: <389796@nixpkgs.nixlore.dev>
References: <389796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389796#issuecomment-2725807455
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/j61sn949dlhw3iz2yly696n6a8znj7jr-tree-sitter-0.25.3/bin/tree-sitter build` (and with --wasm) works in [tree-sitter-bash](https://github.com/tree-sitter/tree-sitter-bash).

Then I tested it with the playground (which you can get with `tree-sitter.override { webUISupport = true; }` on #389807) and the produced `tree-sitter-bash.wasm` by this build works like a charm.
