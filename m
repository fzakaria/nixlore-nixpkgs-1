From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: fix tests
Date: Mon, 05 May 2025 22:39:49 +0000
Message-ID: <404474.c2852516647@nixpkgs.nixlore.dev>
In-Reply-To: <404474@nixpkgs.nixlore.dev>
References: <404474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404474#issuecomment-2852516647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404474 --package python312Packages.torch.tests --package python313Packages.torch.tests`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torch.tests.tester-compileRocm
- python312Packages.torch.tests.tester-rocmAvailable

  :white_check_mark: 4 packages built:

- python312Packages.torch.tests.compileCpu
- python312Packages.torch.tests.tester-compileCpu
- python312Packages.torch.tests.tester-compileCuda
- python312Packages.torch.tests.tester-cudaAvailable

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.torch.tests.compileCpu
- python312Packages.torch.tests.tester-compileCpu
- python312Packages.torch.tests.tester-compileCuda
- python312Packages.torch.tests.tester-cudaAvailable

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python312Packages.torch.tests.compileCpu

  :white_check_mark: 1 package built:

- python312Packages.torch.tests.tester-compileCpu

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python312Packages.torch.tests.compileCpu

  :white_check_mark: 1 package built:

- python312Packages.torch.tests.tester-compileCpu
