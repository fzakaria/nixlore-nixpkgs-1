From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.limine.bios: init
Date: Fri, 23 May 2025 09:35:39 +0000
Message-ID: <391368.c2903859583@nixpkgs.nixlore.dev>
In-Reply-To: <391368@nixpkgs.nixlore.dev>
References: <391368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391368#issuecomment-2903859583
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391368`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15206918840

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- limine.passthru.tests.secureBoot

  :white_check_mark: 4 packages built:

- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi
