From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] lesspipe: 2.14 -> 2.17
Date: Sun, 12 Jan 2025 12:11:23 +0000
Message-ID: <373001.c2585708785@nixpkgs.nixlore.dev>
In-Reply-To: <373001@nixpkgs.nixlore.dev>
References: <373001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373001#issuecomment-2585708785
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373001`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- lesspipe
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

---
### `aarch64-linux`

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

  :x: 6 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :white_check_mark: 1 package built:

- lesspipe

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- darwin.linux-builder
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :white_check_mark: 2 packages built:

- darwin.linux-builder-x86_64
- lesspipe
