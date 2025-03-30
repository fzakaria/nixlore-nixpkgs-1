From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: 51.17 -> 51.21
Date: Sun, 30 Mar 2025 18:29:50 +0000
Message-ID: <394688.c2764688096@nixpkgs.nixlore.dev>
In-Reply-To: <394688@nixpkgs.nixlore.dev>
References: <394688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394688#issuecomment-2764688096
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394688`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bottles
- bottles-unwrapped

  I am getting the following errors while building:
`
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/i2ak06nlqwmrw3fsdad967l3l4cg14ai-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/requirements.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/rijxx2qwgy5rzj9qqhaqr517bfs9vhgj-vulkan_icd.patch
patching file bottles/backend/utils/vulkan.py
Hunk #1 succeeded at 26 (offset -2 lines).
applying patch /nix/store/9hzrr4031ra7b2siffznwdgqnmsv863b-redirect-bugtracker.patch
patching file data/com.usebottles.bottles.metainfo.xml.in.in
Hunk #1 succeeded at 70 (offset 18 lines).
applying patch /nix/store/zb9v1s578zi9v5kkk9939zgz1zq1haks-remove-flatpak-check.patch
patching file bottles/frontend/meson.build
applying patch /nix/store/xw2zdrcfrmr9z6qd1qaxlsyibxcjdg5m-remove-core-tab.patch
patching file bottles/frontend/ui/preferences.blp
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file bottles/frontend/ui/preferences.blp.rej
patching file bottles/frontend/views/preferences.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
4 out of 4 hunks ignored -- saving rejects to file bottles/frontend/views/preferences.py.rej

  `
