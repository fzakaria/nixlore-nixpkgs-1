From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 24 Jun 2025 14:49:40 +0000
Message-ID: <418547.c3000820233@nixpkgs.nixlore.dev>
In-Reply-To: <418547@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#issuecomment-3000820233
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418547 --package ocamlPackages.smtml`
Commit: `9a0046e2ac9c8e0075c16544f42c68fa68a88895`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ocamlPackages.smtml

---

Error logs: `aarch64-darwin`

ocamlPackages.smtml
<pre>
File "doc/dune", lines 4-15, characters 0-288:
 4 | (mdx
 5 |  (deps
 6 |   (source_tree examples)
....
13 |    (not %{lib-available:colibri2.core})
14 |    (not %{lib-available:cvc5})))
15 |  (files :standard - *.mld))
(cd _build/default/doc && ./mdx_gen.bc.exe index.mld) > _build/default/doc/.mdx/index.mld.corrected
Got an error while evaluating:
---
Z3.get_statistics solver
---
Line 1, characters 1-18:
Error: Unbound value Z3.get_statistics
Done: 99% (543/546, 3 left, 1 failed) (jobs: 2)

Done: 99% (543/546, 3 left, 2 failed) (jobs: 1)
                                               </pre>
