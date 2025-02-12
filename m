From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: 2.3 -> 2.14, fix some CVEs
Date: Wed, 12 Feb 2025 21:33:55 +0000
Message-ID: <381011.r2613259995@nixpkgs.nixlore.dev>
In-Reply-To: <381011@nixpkgs.nixlore.dev>
References: <381011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381011#pullrequestreview-2613259995
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good, seems to work fine.

> Should prolly be backported to stable?

[Changelog](https://git.kernel.org/pub/scm/network/ofono/ofono.git/tree/ChangeLog) shows no BC so I'm going to say yes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381011`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- lomiri.lomiri
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.teleports
- modem-manager-gui
- ofono
- ofono.dev

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
