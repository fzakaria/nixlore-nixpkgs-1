From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.trust-store: Fix compatibility with glog 0.7.x, pin Boost to 1.86
Date: Wed, 22 Jan 2025 00:08:42 +0000
Message-ID: <375363.c2605996136@nixpkgs.nixlore.dev>
In-Reply-To: <375363@nixpkgs.nixlore.dev>
References: <375363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375363#issuecomment-2605996136
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375363`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc

---

Tests need #375365 for all their dependencies to build, but a recent test driver change is breaking any OCR in them. Reverting that change makes all of them pass, debugging the OCR stuff separately.
