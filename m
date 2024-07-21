From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libsForQt5.libqofono: 0.103 -> 0.123
Date: Sun, 21 Jul 2024 15:34:05 +0000
Message-ID: <328481.c2241681386@nixpkgs.nixlore.dev>
In-Reply-To: <328481@nixpkgs.nixlore.dev>
References: <328481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328481#issuecomment-2241681386
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328481` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- deltatouch
- libsForQt5.libqofono (plasma5Packages.libqofono)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- lomiri.lomiri
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-security-privacy
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.teleports

---

- All the Lomiri things should be patched as needed. Patches will be dropped again when I batch-bump all of them.
- `deltatouch` depends on it through Lomiri stuff, doesn't use it directly.
- Qt5 plasma-mobile I'm unsure how to check, there's no VM test and all the plasma mobile stuff was seemingly abandoned when samuel left
