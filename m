From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.powerfox: 1.2.1 -> 1.3.0
Date: Wed, 09 Jul 2025 15:53:30 +0000
Message-ID: <423566.c3053169834@nixpkgs.nixlore.dev>
In-Reply-To: <423566@nixpkgs.nixlore.dev>
References: <423566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423566#issuecomment-3053169834
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Darwin with sandboxing, but works without.

---

## `nixpkgs-review` result for [#423566](https://github.com/NixOS/nixpkgs/pull/423566)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423566 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16173237332

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.powerfox
- python312Packages.powerfox
- python312Packages.powerfox.dist
- python313Packages.powerfox
- python313Packages.powerfox.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.powerfox
- python312Packages.powerfox
- python312Packages.powerfox.dist
- python313Packages.powerfox
- python313Packages.powerfox.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python312Packages.powerfox
- python312Packages.powerfox.dist
- python313Packages.powerfox
- python313Packages.powerfox.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python312Packages.powerfox
- python312Packages.powerfox.dist
- python313Packages.powerfox
- python313Packages.powerfox.dist
