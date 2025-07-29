From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Tue, 29 Jul 2025 17:59:42 +0000
Message-ID: <419421.c3133509064@nixpkgs.nixlore.dev>
In-Reply-To: <419421@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#issuecomment-3133509064
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe that will fix it.

Seems to have done it! If anyone reading this uses Darwin, please test.

## `nixpkgs-review` result for [#419421](https://github.com/NixOS/nixpkgs/pull/419421)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419421`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16603434525

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib
