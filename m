From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicator-datetime: 24.5.1 -> 25.4.0, init lomiri-indicator-datetime
Date: Tue, 17 Jun 2025 13:00:12 +0000
Message-ID: <415356.c2980295208@nixpkgs.nixlore.dev>
In-Reply-To: <415356@nixpkgs.nixlore.dev>
References: <415356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415356#issuecomment-2980295208
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415356`
Commit: `bf0458a311b0aa492c3bc4d3c72b148f9fb1af6b`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 7 packages built:

- ayatana-indicator-datetime
- lomiri.lomiri
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev

---

I can't replicate the `nixosTests.lomiri.keymap` from x86_64-linux OfBorg, all `.passthru.tests` pass on my end. Thinking there might be some flakiness, either with the keymap switching keybind not getting caught, or it not being applied yet when we attempt to check it. Something that could be improved.

Will not bother with replicating & debugging test failures from aarch64-linux OfBorg, the runner is likely just too weak to complete things in a timely manner.
