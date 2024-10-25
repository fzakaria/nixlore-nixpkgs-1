From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] crystal: 1.11 -> 1.14
Date: Fri, 25 Oct 2024 09:15:16 +0000
Message-ID: <303173.c2437294594@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173#issuecomment-2437294594
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I'm okay with disabling `checkPhase` if Crystal still works. Not sure how hard it is to fix the tests.

Oh okay, I pushed up a commit with doCheck false, and everything else built fine:

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tijolo

  :white_check_mark: 21 packages built:

- ameba
- amqpcat
- blahaj
- collision
- crystal
- crystal.bin
- crystal.lib
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- scry
- shards
- thicket
- tmuxPlugins.fingers

I'm working with @straight-shoota to figure out the real problem, but I've been at a conference this week so haven't been able to dive in too deep yet, just have been able to reproduce it. He's on [the core team](https://crystal-lang.org/team/) for crystal so I think we'll be able to get to the bottom of it eventually
