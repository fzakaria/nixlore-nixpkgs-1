From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.26.0 -> 0.26.1
Date: Sat, 12 Dec 2026 03:45:56 +0000
Message-ID: <601106.c7643713459@nixpkgs.nixlore.dev>
In-Reply-To: <601106@nixpkgs.nixlore.dev>
References: <601106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601106#issuecomment-7643713459
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601106 --tests`
Commit: [`083e58a4484b87266624e578192a7315f3bf4565`](https://github.com/NixOS/nixpkgs/commit/083e58a4484b87266624e578192a7315f3bf4565) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/083e58a4484b87266624e578192a7315f3bf4565..pull/601106/head))
Merge: [`d3d0d349de8832c7cf6c24b7f7aa2a3cd765014a`](https://github.com/NixOS/nixpkgs/commit/d3d0d349de8832c7cf6c24b7f7aa2a3cd765014a)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/48926307421/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- freetube.tests.wayland
- freetube.tests.xorg

  :white_check_mark: 1 package built:

- freetube

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- freetube.tests.xorg
- freetube.tests.wayland

  :white_check_mark: 1 package built:

- freetube

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- freetube.tests.wayland
- freetube.tests.xorg

  :white_check_mark: 1 package built:

- freetube
