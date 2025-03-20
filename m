From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: 0.14.1 -> 0.15.1
Date: Thu, 20 Mar 2025 09:05:35 +0000
Message-ID: <391000.r2701782520@nixpkgs.nixlore.dev>
In-Reply-To: <391000@nixpkgs.nixlore.dev>
References: <391000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391000#pullrequestreview-2701782520
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391000`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist

---

Also tested running it, with:
```
nix-shell -E 'with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/pull/391000/head.tar.gz") {}; mkShell { buildInputs = [ (python3.withPackages (ps: [ ps.llm ps.llm-anthropic ])) ]; }'

Here is some random text:

The old lighthouse stood sentinel on rocky shores, its beam cutting...```

Reviewed-by: aos <aos@users.noreply.github.com>
