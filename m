From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: 0.13.0 -> 0.13.1
Date: Fri, 08 Nov 2024 18:53:35 +0000
Message-ID: <352337.c2465538337@nixpkgs.nixlore.dev>
In-Reply-To: <352337@nixpkgs.nixlore.dev>
References: <352337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352337#issuecomment-2465538337
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352337`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- teleport (teleport_16)
- teleport.client (teleport_16.client)

  :white_check_mark: 5 packages built:

- pagefind
- perseus-cli
- teleport_15
- teleport_15.client
- wasm-pack

Not a regression, teleport darwin build is broken on master as well.
