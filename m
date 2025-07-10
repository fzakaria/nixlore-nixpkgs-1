From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioftp: 0.25.2 -> 0.26.2
Date: Thu, 10 Jul 2025 22:39:15 +0000
Message-ID: <421811.c3059361822@nixpkgs.nixlore.dev>
In-Reply-To: <421811@nixpkgs.nixlore.dev>
References: <421811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421811#issuecomment-3059361822
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Darwin (GitHub Actions) with `sandbox = true`. But `false` works!

## `nixpkgs-review` result for [#421811](https://github.com/NixOS/nixpkgs/pull/421811)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421811 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16199868822

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.aioftp
- python312Packages.aioftp.dist
- python313Packages.aioftp
- python313Packages.aioftp.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.aioftp
- python312Packages.aioftp.dist
- python313Packages.aioftp
- python313Packages.aioftp.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python312Packages.aioftp
- python312Packages.aioftp.dist
- python313Packages.aioftp
- python313Packages.aioftp.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python312Packages.aioftp
- python312Packages.aioftp.dist
- python313Packages.aioftp
- python313Packages.aioftp.dist
