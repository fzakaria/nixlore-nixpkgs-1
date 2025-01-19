From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sun, 19 Jan 2025 05:45:51 +0000
Message-ID: <374697.c2600646585@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600646585
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374697`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- nbqa
- nixpkgs-openjdk-updater
- ruff
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- tests.devShellTools.nixos <https://gist.github.com/natsukium/5a621acf552dc4a54ac4d630b241ac1c>
- tests.testers.lycheeLinkCheck.network <https://gist.github.com/natsukium/17720008727c7c5b5a875d4219f99354>
- tests.testers.runNixOSTest-example <https://gist.github.com/natsukium/9e5585102ea09df8c0778a1c86617e00>
- tests.trivial-builders.references <https://gist.github.com/natsukium/9a5bd1e56f4a524ba398418dd94bb973>

  :white_check_mark: 4 packages built:

- nbqa
- nixpkgs-openjdk-updater
- ruff
- tests.testers.nixosTest-example

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- tests.devShellTools.nixos <https://gist.github.com/natsukium/62d699e4ccff0e6787cc124f9155666b>
- tests.testers.lycheeLinkCheck.network <https://gist.github.com/natsukium/a36ca0aed06edda65348a8e3082e263f>
- tests.testers.nixosTest-example <https://gist.github.com/natsukium/317d7617537c8df39aa6ff79e7fe6c0a>
- tests.testers.runNixOSTest-example <https://gist.github.com/natsukium/581006bdfa34ce5e17878df926b92151>
- tests.trivial-builders.references <https://gist.github.com/natsukium/28deb9d2cfb1c327fada125dd26f0185>

  :white_check_mark: 3 packages built:

- nbqa
- nixpkgs-openjdk-updater
- ruff

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.trivial-builders.references <https://gist.github.com/natsukium/bb1e3c25c4510b769bb137f1d0a9d056>

  :white_check_mark: 7 packages built:

- nbqa
- nixpkgs-openjdk-updater
- ruff
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
