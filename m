From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.qdldl: 0.1.7.post4 -> 0.1.7.post5
Date: Tue, 14 Jan 2025 15:33:22 +0000
Message-ID: <371256.c2590260590@nixpkgs.nixlore.dev>
In-Reply-To: <371256@nixpkgs.nixlore.dev>
References: <371256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371256#issuecomment-2590260590
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371256`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.bambi

  :x: 4 packages failed to build:

- python312Packages.blackjax
- python312Packages.jaxopt <https://gist.github.com/natsukium/b548efc993ec5755e0f30a0295a62124>
- python313Packages.blackjax
- python313Packages.jaxopt <https://gist.github.com/natsukium/83d7fa124ec340525dff6eb949d9f5c2>

  :white_check_mark: 14 packages built:

- python312Packages.cvxpy
- python312Packages.mim-solvers
- python312Packages.osqp
- python312Packages.pepit
- python312Packages.qdldl
- python312Packages.qpsolvers
- python312Packages.qutip
- python312Packages.scikit-survival
- python313Packages.cvxpy
- python313Packages.mim-solvers
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.qdldl
- python313Packages.scikit-survival

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.bambi

  :x: 1 package failed to build:

- python313Packages.mim-solvers <https://gist.github.com/natsukium/3faed3a6125ad16c75d7744d5b697c52>

  :white_check_mark: 17 packages built:

- python312Packages.blackjax
- python312Packages.cvxpy
- python312Packages.jaxopt
- python312Packages.mim-solvers
- python312Packages.osqp
- python312Packages.pepit
- python312Packages.qdldl
- python312Packages.qpsolvers
- python312Packages.qutip
- python312Packages.scikit-survival
- python313Packages.blackjax
- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.qdldl
- python313Packages.scikit-survival

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- python312Packages.mim-solvers
- python312Packages.qpsolvers
- python313Packages.mim-solvers

  :white_check_mark: 10 packages built:

- python312Packages.cvxpy
- python312Packages.osqp
- python312Packages.pepit
- python312Packages.qdldl
- python312Packages.scikit-survival
- python313Packages.cvxpy
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.qdldl
- python313Packages.scikit-survival

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.bambi

  :x: 3 packages failed to build:

- python312Packages.mim-solvers
- python312Packages.qpsolvers
- python313Packages.mim-solvers

  :white_check_mark: 14 packages built:

- python312Packages.blackjax
- python312Packages.cvxpy
- python312Packages.jaxopt
- python312Packages.osqp
- python312Packages.pepit
- python312Packages.qdldl
- python312Packages.scikit-survival
- python313Packages.blackjax
- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.qdldl
- python313Packages.scikit-survival
