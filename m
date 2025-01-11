From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] lesspipe: 2.11 -> 2.14
Date: Sat, 11 Jan 2025 17:52:41 +0000
Message-ID: <372222.c2585356659@nixpkgs.nixlore.dev>
In-Reply-To: <372222@nixpkgs.nixlore.dev>
References: <372222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372222#issuecomment-2585356659
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372222`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :white_check_mark: 1 package built:

- lesspipe

---
### `x86_64-darwin`

  :x: 7 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- lesspipe
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- lesspipe
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
