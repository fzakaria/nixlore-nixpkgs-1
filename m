From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] decklink: fix build for kernel 6.15
Date: Mon, 30 Jun 2025 08:29:19 +0000
Message-ID: <421094.c3018261897@nixpkgs.nixlore.dev>
In-Reply-To: <421094@nixpkgs.nixlore.dev>
References: <421094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421094#issuecomment-3018261897
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421094`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/15965905723

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- linuxPackages_latest-libre.decklink (linuxKernel.packages.linux_latest_libre.decklink)

  :white_check_mark: 3 packages built:

- linuxPackages_latest.decklink (linuxKernel.packages.linux_6_15.decklink)
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- linuxPackages_latest.decklink (linuxKernel.packages.linux_6_15.decklink)
- linuxPackages_latest-libre.decklink (linuxKernel.packages.linux_latest_libre.decklink)

---

Error logs: `aarch64-linux`

linuxPackages_latest.decklink
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vppwkaw12zszbqi1c851ic90n5jshsyf-blackmagic-desktop-video-14.4-src.tar.gz
source root is Blackmagic_Desktop_Video_Linux_14.4.1
setting SOURCE_DATE_EPOCH to timestamp 1737715295 of file "/build/desktopvideo-14.4.1a4-aarch64/usr/src/blackmagic-io-14.4.1a4/bmio_subdriver.h"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/jw4gq6h2mjl3i56fqpdqjli8dhrbhr5s-01-update-makefiles
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/blackmagic-14.4.1a4/Makefile
|+++ b/blackmagic-14.4.1a4/Makefile
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file blackmagic-io-14.4.1a4/Makefile</pre>
