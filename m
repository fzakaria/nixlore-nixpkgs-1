From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klick: fix cross build
Date: Wed, 15 Jan 2025 19:08:16 +0000
Message-ID: <373479.c2593734663@nixpkgs.nixlore.dev>
In-Reply-To: <373479@nixpkgs.nixlore.dev>
References: <373479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373479#issuecomment-2593734663
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373479`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- klick

`nix build -L .#pkgsCross.armv7l-hf-multiplatform.klick` is OK.
