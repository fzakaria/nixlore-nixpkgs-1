From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-js: 3.21.2 -> 4.0.0
Date: Thu, 04 Sep 2025 13:26:17 +0000
Message-ID: <413144.c3253718356@nixpkgs.nixlore.dev>
In-Reply-To: <413144@nixpkgs.nixlore.dev>
References: <413144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413144#issuecomment-3253718356
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 413144`
Commit: [`d77afc4c6493c405ac65a813a2e3a14e46678238`](https://github.com/NixOS/nixpkgs/commit/d77afc4c6493c405ac65a813a2e3a14e46678238) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d77afc4c6493c405ac65a813a2e3a14e46678238..pull/413144/head))
Merge: [`1a7f1d05bb86afa0a0bed1343521c176df3de787`](https://github.com/NixOS/nixpkgs/commit/1a7f1d05bb86afa0a0bed1343521c176df3de787)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17457189501

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js

---

Error logs: `x86_64-linux`

protoc-gen-js
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rlmjgzmcsjykxqz0yizggl0gdchm4xnr-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
Computing main repo mapping:
ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/abseil-cpp/20250512.1/MODULE.bazel: Unknown host: bcr.bazel.build
</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- anytype
- anytype-heart
- protoc-gen-js
