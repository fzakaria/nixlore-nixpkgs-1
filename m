From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: 1.9.1 -> 1.10.0
Date: Tue, 18 Feb 2025 20:38:11 +0000
Message-ID: <382096.c2666881016@nixpkgs.nixlore.dev>
In-Reply-To: <382096@nixpkgs.nixlore.dev>
References: <382096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382096#issuecomment-2666881016
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382096`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nickel
- nickel.nls
- nls

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- nickel
- nickel.nls
- nls

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- nickel
- nickel.nls
- nls

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- nickel
- nickel.nls
- nls

seems to break on aarch64-linux
https://gist.github.com/pbsds/be665c5e2a6081e307a8de6e3e728764
