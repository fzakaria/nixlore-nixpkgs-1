From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-synapse: split into multiple packages in by-name
Date: Wed, 19 Feb 2025 16:41:28 +0000
Message-ID: <382659.r2627397513@nixpkgs.nixlore.dev>
In-Reply-To: <382659@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659#pullrequestreview-2627397513
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm slightly concerned why `nixpkgs-review` didn't build matrix-synapse?

But, I ran `nix build '.#matrix-synapse'` when checked out to this PR and it built fine, so I think this is fine on the Synapse side of things.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382659`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rust-synapse-state-compress
- synadm
- synadm.dist

Reviewed-by: sumnerevans <sumnerevans@users.noreply.github.com>
