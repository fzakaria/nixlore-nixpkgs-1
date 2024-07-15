From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graalvm-ce: 22.0.0 -> 22.0.1; graalvmCEPackages.{graaljs,graalnodejs}: 23.1.0 -> 24.0.1
Date: Mon, 15 Jul 2024 17:57:22 +0000
Message-ID: <327385.c2229076450@nixpkgs.nixlore.dev>
In-Reply-To: <327385@nixpkgs.nixlore.dev>
References: <327385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327385#issuecomment-2229076450
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327385` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- dapl-native
- dbqn-native
- obb

  1 package failed to build:

- scala-update

  13 packages built:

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
- neil
- yamlscript
- zprint

`scala-update` is also broken in `master`.
