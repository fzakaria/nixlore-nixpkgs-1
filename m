From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped: fix build with icu 75
Date: Mon, 24 Mar 2025 06:03:00 +0000
Message-ID: <392621.c2746983126@nixpkgs.nixlore.dev>
In-Reply-To: <392621@nixpkgs.nixlore.dev>
References: <392621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392621#issuecomment-2746983126
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works, except it seems texpresso needs to be updated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392621`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- texpresso

  :white_check_mark: 2 packages built:

- tectonic
- tectonic-unwrapped
