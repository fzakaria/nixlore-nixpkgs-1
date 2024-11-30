From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGraalvm: fix build on x86_64-darwin
Date: Sat, 30 Nov 2024 01:01:41 +0000
Message-ID: <360254.c2508767331@nixpkgs.nixlore.dev>
In-Reply-To: <360254@nixpkgs.nixlore.dev>
References: <360254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360254#issuecomment-2508767331
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360254`

---
### `x86_64-linux`

---
### `aarch64-linux`

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- dapl-native
- dbqn-native
- obb

  :x: 3 packages failed to build:

- certificate-ripper
- graalvmCEPackages.graalnodejs
- scala-update

  :white_check_mark: 17 packages built:

- babashka
- babashka-unwrapped
- bbin
- clj-kondo
- cljfmt
- clojure-lsp
- cq
- graalvm-ce
- graalvmCEPackages.graaljs
- graalvmCEPackages.graalpy
- graalvmCEPackages.truffleruby
- jet
- kdePackages.stdenv
- neil
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- dapl-native
- dbqn-native
- obb

  :white_check_mark: 16 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- clojure-lsp
- cq
- graalvm-ce
- jet
- kdePackages.stdenv
- neil
- scala-update
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint
