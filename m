From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Tue, 13 May 2025 00:58:20 +0000
Message-ID: <405978.c2874708261@nixpkgs.nixlore.dev>
In-Reply-To: <405978@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#issuecomment-2874708261
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405978`

Logs: https://github.com/osbm/nixpkgs-review-gha/actions/runs/14985672664

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.skorch
- python312Packages.skorch.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.skorch
- python312Packages.skorch.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.skorch
- python312Packages.skorch.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist

  :x: 2 packages failed to build:

- python312Packages.skorch
- python312Packages.skorch.dist
