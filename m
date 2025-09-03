From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 03 Sep 2025 01:06:35 +0000
Message-ID: <417062.c3247307451@nixpkgs.nixlore.dev>
In-Reply-To: <417062@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#issuecomment-3247307451
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417062 --package libkrun-efi.passthru.tests --package krunkit.passthru.tests`
Commit: `b52ff139be531c19df1ce78227c4afd5d2902a81`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- krunkit.passthru.tests.withoutGpu
- krunkit.passthru.tests.withoutGpu.dev
- libkrun-efi.passthru.tests.virglrenderer
- libkrun-efi.passthru.tests.virglrenderer.debug
- libkrun-efi.passthru.tests.withoutGpu
- libkrun-efi.passthru.tests.withoutGpu.dev

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- krunkit.passthru.tests.withoutGpu
- krunkit.passthru.tests.withoutGpu.dev
- libkrun-efi.passthru.tests.virglrenderer
- libkrun-efi.passthru.tests.virglrenderer.debug
- libkrun-efi.passthru.tests.withoutGpu
- libkrun-efi.passthru.tests.withoutGpu.dev

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- libkrun-efi.passthru.tests.virglrenderer

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- krunkit.passthru.tests.withoutGpu
- krunkit.passthru.tests.withoutGpu.dev (krunkit.passthru.tests.withoutGpu.dev.dev)
- libkrun-efi.passthru.tests.virglrenderer
