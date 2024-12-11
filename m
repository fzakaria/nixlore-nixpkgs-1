From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request: ci/eval: evaluate the `tests` attribute of packages and callables
Date: Wed, 11 Dec 2024 20:01:48 +0000
Message-ID: <364339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364339
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs developers typically add per-package package tests as `<drv>.tests.<name>` (the `passthru.tests`). Evaluating them tree-wide helps discover changed package tests under the `tests` attribute.

It is also a great chance to implement NixOS/ofborg#578 and extend the use of the `tests` attributes to callables (attribute sets as functions). This way, build helpers could provide their own package test sets via the `<function>.tests` attribute without creating a separate entry under `pkgs.tests`.

## Technical details

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364339
