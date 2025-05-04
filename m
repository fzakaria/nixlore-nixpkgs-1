From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gz-utils: correct dependencies, run tests, build docs
Date: Sun, 04 May 2025 16:29:47 +0000
Message-ID: <401787.c2849302149@nixpkgs.nixlore.dev>
In-Reply-To: <401787@nixpkgs.nixlore.dev>
References: <401787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401787#issuecomment-2849302149
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully.
@bengsparks is correct, one commit per logical unit, see the commit conventions:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
I looked at the commits and they are self consistent.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401787`
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gz-utils
- gz-utils.doc
