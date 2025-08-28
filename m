From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Thu, 28 Aug 2025 17:08:45 +0000
Message-ID: <344744.c3234286332@nixpkgs.nixlore.dev>
In-Reply-To: <344744@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#issuecomment-3234286332
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 344744`
Commit: `d3f69ec125f908a34379e56a71a3aa5d71865fe9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dstep

  :white_check_mark: 10 packages built:

- btdu
- dub-to-nix
- dubBuildHook
- dubCheckHook
- dubSetupHook
- inochi-creator
- inochi-session
- literate
- luneta
- serve-d

---

Error logs: `x86_64-linux`

dstep
<pre>----------------
??:? [0x45f5d6]
??:? [0x45f242]
??:? [0x48565e]
??:? [0x4674ef]
??:? [0x42cf55]
??:? [0x42c434]
??:? [0x429505]
??:? [0x428255]
??:? [0x407f1e]
??:? [0x4077c6]
??:? [0x407343]
??:? [0x4671cc]
??:? [0x4670c6]
??:? [0x466f1c]
??:? [0x408d41]
??:? [0x7ffff7c2a4d7]
??:? __libc_start_main [0x7ffff7c2a59a]
??:? [0x404a14]
Error: /build/configure-55383a failed with status: 1</pre>
