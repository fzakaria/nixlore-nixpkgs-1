From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: correct regex in pythonize_name()
Date: Mon, 07 Jul 2025 01:35:29 +0000
Message-ID: <423064.c3043240789@nixpkgs.nixlore.dev>
In-Reply-To: <423064@nixpkgs.nixlore.dev>
References: <423064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423064#issuecomment-3043240789
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423064 --checkout commit`
Commit: `98b97a20115cdeadf48f0c76e2232f16e9adbb46`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.testers.runNixOSTest-extendNixOS

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
