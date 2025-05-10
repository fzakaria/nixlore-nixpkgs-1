From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.2 -> 1.4.3
Date: Sat, 10 May 2025 11:55:18 +0000
Message-ID: <405867.r2830759346@nixpkgs.nixlore.dev>
In-Reply-To: <405867@nixpkgs.nixlore.dev>
References: <405867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405867#pullrequestreview-2830759346
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. All outputs seem to run correctly.

`fetchpatch` on line 3 could be removed though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405867`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- btop
- btop-cuda
- btop-rocm

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
