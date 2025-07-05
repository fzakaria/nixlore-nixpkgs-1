From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 05 Jul 2025 15:24:11 +0000
Message-ID: <420680.c3039162966@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3039162966
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420680`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/16089408263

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
buildPhase completed in 6 minutes 43 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
Caught SIGILL in blst_cgo_init, consult <blst>/bindings/go/README.md.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/qlz3pk2nsgna88gj9sp8vjam6rh3s4rb-avalanche-cli-1.9.0/share/bash-completion/completions/avalanche.bash' does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanche-cli
