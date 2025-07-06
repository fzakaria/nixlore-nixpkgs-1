From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sun, 06 Jul 2025 13:57:43 +0000
Message-ID: <420680.c3041679634@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3041679634
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420680`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/16099696519

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avalanche-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avalanche-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- avalanche-cli

---

Error logs: `x86_64-darwin`

avalanche-cli
<pre>Building subPackage ./tests/e2e/testcases/subnet
Building subPackage ./tests/e2e/testcases/subnet/non-sov/local
Building subPackage ./tests/e2e/testcases/subnet/non-sov/public
Building subPackage ./tests/e2e/testcases/subnet/sov/addRemoveValidatorPoA
Building subPackage ./tests/e2e/testcases/subnet/sov/addRemoveValidatorPoS
Building subPackage ./tests/e2e/testcases/subnet/sov/addValidatorLocal
Building subPackage ./tests/e2e/testcases/subnet/sov/etna
Building subPackage ./tests/e2e/testcases/subnet/sov/local
Building subPackage ./tests/e2e/testcases/subnet/sov/public
Building subPackage ./tests/e2e/testcases/upgrade/non-sov
Building subPackage ./tests/e2e/testcases/upgrade/sov
Building subPackage ./tests/e2e/testcases/validatormanager
Building subPackage ./tests/e2e/utils
buildPhase completed in 6 minutes 14 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/qkfk6swrkg7smg85za0h12rwxsy6ass1-avalanche-cli-1.9.0/share/bash-completion/completions/avalanche.bash' does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanche-cli
