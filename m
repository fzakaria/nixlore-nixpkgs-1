From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Tue, 15 Jul 2025 11:01:02 +0000
Message-ID: <424775.c3073158217@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3073158217
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424775`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16290703265

---
### `x86_64-linux` (sandbox = true)

  :x: 13 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist

---

Error logs: `x86_64-linux`

lixPackageSets.git.lix
<pre>[143/143] 🌖 lix:installcheck / functional2                                                          8/300s
[143/143] 🌗 lix:installcheck / functional2                                                          9/300s
[143/143] 🌘 lix:installcheck / functional2                                                         10/300s
[143/143] 🌑 lix:installcheck / functional2                                                         11/300s
[143/143] 🌒 lix:installcheck / functional2                                                         12/300s
[143/143] 🌓 lix:installcheck / functional2                                                         13/300s
[143/143] 🌔 lix:installcheck / functional2                                                         14/300s
[143/143] 🌕 lix:installcheck / functional2                                                         15/300s
[143/143] 🌖 lix:installcheck / functional2                                                         16/300s
[143/143] 🌗 lix:installcheck / functional2                                                         17/300s
[143/143] 🌘 lix:installcheck / functional2                                                         18/300s
[143/143] 🌑 lix:installcheck / functional2                                                         19/300s
[143/143] 🌒 lix:installcheck / functional2                                                         20/300s
143/143 lix:installcheck / functional2                                              OK              21.60s

Ok:                129
Fail:              11
Skipped:           3

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 13 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist

---

Error logs: `aarch64-linux`

lixPackageSets.git.lix
<pre>[142-143/143] 🌗 lix:installcheck / functional2                                                      5/300s
[142-143/143] 🌘 lix:installcheck / functional-binary-cache-build-remote                            16/300s
142/143 lix:installcheck / functional-binary-cache-build-remote                     OK              16.09s
[143/143] 🌑 lix:installcheck / functional2                                                          6/300s
[143/143] 🌒 lix:installcheck / functional2                                                          7/300s
[143/143] 🌓 lix:installcheck / functional2                                                          8/300s
[143/143] 🌔 lix:installcheck / functional2                                                          9/300s
[143/143] 🌕 lix:installcheck / functional2                                                         10/300s
[143/143] 🌖 lix:installcheck / functional2                                                         11/300s
[143/143] 🌗 lix:installcheck / functional2                                                         12/300s
[143/143] 🌘 lix:installcheck / functional2                                                         13/300s
[143/143] 🌑 lix:installcheck / functional2                                                         14/300s
[143/143] 🌒 lix:installcheck / functional2                                                         15/300s
143/143 lix:installcheck / functional2                                              OK              16.81s

Ok:                129
Fail:              11
Skipped:           3

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
