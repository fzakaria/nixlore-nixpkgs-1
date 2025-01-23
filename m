From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: 2024.2 -> 2025
Date: Thu, 23 Jan 2025 08:01:24 +0000
Message-ID: <373936.c2609099014@nixpkgs.nixlore.dev>
In-Reply-To: <373936@nixpkgs.nixlore.dev>
References: <373936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373936#issuecomment-2609099014
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373936`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pynac <https://gist.github.com/natsukium/ec6f9d3181111092dd8d67e1535d30a4>

  :white_check_mark: 7 packages built:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- labplot
- latex2html
- polymake
- sage
- sageWithDoc
- singular

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- labplot
- pynac <https://gist.github.com/natsukium/6e83229ad3bd6513b3bdba324ad7b53f>
- sage
- sageWithDoc

  :white_check_mark: 3 packages built:

- latex2html
- polymake
- singular

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- pynac
- singular <https://gist.github.com/natsukium/e0d5981ea8c868ed612426165f20c7f1>

  :white_check_mark: 1 package built:

- latex2html

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- pynac
- sageWithDoc
- singular <https://gist.github.com/natsukium/6f51372eb753458d51d3c833ddf9ca8b>

  :white_check_mark: 2 packages built:

- latex2html
- sage
