From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] onedrive: patch to fix openssl error
Date: Sun, 08 Dec 2024 17:10:46 +0000
Message-ID: <362843.c2526264982@nixpkgs.nixlore.dev>
In-Reply-To: <362843@nixpkgs.nixlore.dev>
References: <362843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362843#issuecomment-2526264982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362843`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist

---

failure is:
```
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/bfamhpjanmhajpp60sf9sghnhy4cip9c-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/1kphywzrvvc96igcj3ryjqhy00sw2bc1-fix-openssl-version-check-error.patch
       > patching file src/util.d
       > Hunk #1 FAILED at 1446.
       > 1 out of 1 hunk FAILED -- saving rejects to file src/util.d.rej
```
The patch doesn't apply cleanly.
