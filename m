From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 08:28:04 +0000
Message-ID: <360339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the github action for eval output the added, removed and changed paths in the summary.

The paths were already available in json format in `changed-paths.json`.
This PR adds a human-readable representation to the summary of the format (not in a code block)
```
## Added


## Removed

graalvmCEPackages.graalvm-ce-musl
graalvmCEPackages.stdenv

## Changed

babashka
babashka-unwrapped
bbin
certificate-ripper
clj-kondo
cljfmt
clojure-lsp
cq
dapl-native
dbqn-native
graalvm-ce
graalvmCEPackages.graaljs
graalvmCEPackages.graalnodejs
graalvmCEPackages.graalpy
graalvmCEPackages.graalvm-ce
graalvmCEPackages.truffleruby
jet
neil
obb
scala-update
tests.writers.bin.babashka
tests.writers.simple.babashka
tests.writers.wrapping.babashka
tests.writers.wrapping.babashka-bin
vscode-extensions.betterthantomorrow.calva
yamlscript
zprint
```
## Things done

created https://github.com/itepastra/nixpkgs/pull/3 to see what the result looks like

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360339
base-commit: e30e3649008fc1ffc1c3cc895a333b316901a06e
