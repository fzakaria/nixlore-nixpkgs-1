From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.10 -> 0.20.11
Date: Thu, 05 Dec 2024 11:23:33 +0000
Message-ID: <362043.r2481381126@nixpkgs.nixlore.dev>
In-Reply-To: <362043@nixpkgs.nixlore.dev>
References: <362043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362043#pullrequestreview-2481381126
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good to me! Since all versions since 0.20.7 were relatively minor, would like me to backport a 0.20.7 -> 0.20.11 update to 24.11?

---
```console
$ ./eza --version
eza - A modern, maintained replacement for ls
v0.20.11 [+git]
https://github.com/eza-community/eza
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362043`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- eza
- eza.man

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
