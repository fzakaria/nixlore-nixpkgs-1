From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix permissions of file copied from store
Date: Wed, 05 Nov 2025 21:38:25 +0000
Message-ID: <289575.c3493616128@nixpkgs.nixlore.dev>
In-Reply-To: <289575@nixpkgs.nixlore.dev>
References: <289575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289575#issuecomment-3493616128
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 289575`
Commit: [`6f4f359b6354cbb87d908aa62e32bfbcf7418649`](https://github.com/NixOS/nixpkgs/commit/6f4f359b6354cbb87d908aa62e32bfbcf7418649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f4f359b6354cbb87d908aa62e32bfbcf7418649..pull/289575/head))
Merge: [`50c211ebe13a1c04633223c4aca71d20b27a6115`](https://github.com/NixOS/nixpkgs/commit/50c211ebe13a1c04633223c4aca71d20b27a6115)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19116405421

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---

Error logs: `x86_64-darwin`

isabelle
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
### Building Isabelle/Scala (/nix/build/nix-10152-1213594871/Isabelle2025/lib/classes/isabelle.jar) ... (sandbox = relaxed)
### Building Demo (/nix/build/nix-10152-1213594871/Isabelle2025/src/Tools/Demo/lib/demo.jar) ... (sandbox = relaxed)
Started at Wed Nov 5 21:37:22 GMT 2025 (polyml-for-isabelle-2025_x86_64-darwin on sjc20-cw713-bc0ea16a-04dd-414d-a002-498d6454c0e4-8EC0AAA1B49C)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;x86_64-darwin&quot;
ML_HOME=&quot;/nix/store/3qw0ykvbkpz4b0k3ln7k293rgp1ckr7v-polyml-for-isabelle-2025/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2025-11-05 21:37:26.235 java[18230:82974] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---

Error logs: `aarch64-darwin`

isabelle
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
### Building Isabelle/Scala (/nix/build/nix-7560-2003511708/Isabelle2025/lib/classes/isabelle.jar) ... (sandbox = relaxed)
### Building Demo (/nix/build/nix-7560-2003511708/Isabelle2025/src/Tools/Demo/lib/demo.jar) ... (sandbox = relaxed)
Started at Wed Nov 5 21:18:56 GMT 2025 (polyml-for-isabelle-2025_aarch64-darwin on iad20-gt1020-5ebae457-79bd-4250-99c0-fb3b868b5419-12673C50555C)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;aarch64-darwin&quot;
ML_HOME=&quot;/nix/store/xkrj1sdigwx4lyf51whirqy7m2l9k0x3-polyml-for-isabelle-2025/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2025-11-05 21:18:56.351 java[10001:48961] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>
