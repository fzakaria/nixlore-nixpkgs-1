From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ha-mcp: allow local networking on darwin,python3Packages.ha-mcp: disable busy port tests on darwin
Date: Fri, 11 Dec 2026 20:51:25 +0000
Message-ID: <601006.c7634483194@nixpkgs.nixlore.dev>
In-Reply-To: <601006@nixpkgs.nixlore.dev>
References: <601006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601006#issuecomment-7634483194
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211205125.CfhimD6jdGt2JW58bsSWmRcbx5Pas2ZTqN-CfKU3vFM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601006`
Commit: [`be1ed45445171ed2249e2c160e6caf2c24fcbb05`](https://github.com/NixOS/nixpkgs/commit/be1ed45445171ed2249e2c160e6caf2c24fcbb05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be1ed45445171ed2249e2c160e6caf2c24fcbb05..pull/601006/head))
Merge: [`b9ddabc2d384ac81b515692f0eab6284ac2598d8`](https://github.com/NixOS/nixpkgs/commit/b9ddabc2d384ac81b515692f0eab6284ac2598d8)

Triggered by @JamieMagee (1358764)
Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/48870180393/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp
