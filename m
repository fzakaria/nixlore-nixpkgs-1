From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Wed, 28 May 2025 12:51:40 +0000
Message-ID: <379994.c2916197972@nixpkgs.nixlore.dev>
In-Reply-To: <379994@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#issuecomment-2916197972
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379994`
Commit: `e5915fe719873edd38c2fc3562bfa18b0e7aee5b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprpanel

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprpanel

---

Error logs: `x86_64-linux`

hyprpanel
<pre>|+++ b/src/components/bar/exports.ts
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
patching file src/components/bar/index.tsx
Hunk #1 FAILED at 9.
Hunk #2 FAILED at 53.
2 out of 2 hunks FAILED -- saving rejects to file src/components/bar/index.tsx.rej
patching file src/components/bar/modules/systray/index.tsx
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/components/bar/modules/systray/index.tsx.rej
The next patch would delete the file src/globals/systray.ts,
which does not exist!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored</pre>

---

Error logs: `aarch64-linux`

hyprpanel
<pre>|+++ b/src/components/bar/exports.ts
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
patching file src/components/bar/index.tsx
Hunk #1 FAILED at 9.
Hunk #2 FAILED at 53.
2 out of 2 hunks FAILED -- saving rejects to file src/components/bar/index.tsx.rej
patching file src/components/bar/modules/systray/index.tsx
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/components/bar/modules/systray/index.tsx.rej
The next patch would delete the file src/globals/systray.ts,
which does not exist!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored</pre>
