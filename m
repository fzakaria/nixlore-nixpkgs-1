From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cx-freeze: fix build
Date: Thu, 10 Jul 2025 22:10:02 +0000
Message-ID: <424161.r3007552752@nixpkgs.nixlore.dev>
In-Reply-To: <424161@nixpkgs.nixlore.dev>
References: <424161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424161#pullrequestreview-3007552752
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, build on NixOS and can confirm cx-freeze builds and works.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424161`
Commit: `9c4c3c27af0676919538236efa7d5e12f5c5618b`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- easyabc
- python312Packages.cx-freeze
- python312Packages.cx-freeze.dist
- python313Packages.cx-freeze
- python313Packages.cx-freeze.dist

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
