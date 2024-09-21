From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.manimpango: 0.5.0 -> 0.6.0
Date: Sat, 21 Sep 2024 06:11:30 +0000
Message-ID: <341877.c2365021023@nixpkgs.nixlore.dev>
In-Reply-To: <341877@nixpkgs.nixlore.dev>
References: <341877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341877#issuecomment-2365021023
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341877` at a909e63b run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.manimpango <https://gist.github.com/natsukium/e404a622acc9962bd2f898e8db471874>
- python312Packages.manimpango <https://gist.github.com/natsukium/6d2c2746d572b2b7714d5b947641623d>

--------

Result of `nixpkgs-review pr 341877` at a909e63b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- emote
- manim (python312Packages.manim)
- manim-slides
- python311Packages.manim
- python311Packages.manim-slides
- python311Packages.manimpango
- python312Packages.manim-slides
- python312Packages.manimpango
- smile

--------

Result of `nixpkgs-review pr 341877` at 59053abd run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 7 packages marked as broken and skipped:

- manim
- manim-slides
- python311Packages.manim
- python311Packages.manim-slides
- python312Packages.manim
- python312Packages.manim-slides
- smile

  :white_check_mark: 2 packages built:

- python311Packages.manimpango
- python312Packages.manimpango
