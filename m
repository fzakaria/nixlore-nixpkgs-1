From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fewer empty lines in generated config
Date: Mon, 22 Sep 2025 02:57:40 +0000
Message-ID: <392527.c3316597192@nixpkgs.nixlore.dev>
In-Reply-To: <392527@nixpkgs.nixlore.dev>
References: <392527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392527#issuecomment-3316597192
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 392527`
Commit: [`7ebfdde615d679b8227d0f174246e3fcf2e39957`](https://github.com/NixOS/nixpkgs/commit/7ebfdde615d679b8227d0f174246e3fcf2e39957) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ebfdde615d679b8227d0f174246e3fcf2e39957..pull/392527/head))
Merge: [`89842a355f6793ab48499972d79c1af551e67d80`](https://github.com/NixOS/nixpkgs/commit/89842a355f6793ab48499972d79c1af551e67d80)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17900364526

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 4 packages built:

- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
