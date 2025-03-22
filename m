From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: 24.5.0 -> 24.5.1
Date: Sat, 22 Mar 2025 20:17:34 +0000
Message-ID: <390249.c2745560588@nixpkgs.nixlore.dev>
In-Reply-To: <390249@nixpkgs.nixlore.dev>
References: <390249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390249#issuecomment-2745560588
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390249`

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- ayatana-indicator-datetime
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service

---

`nixosTests.ayatana-indicators` passes on my RPi. Ready to blame it on the weaker-than-before aarch64 CI machine, and something randomly going wrong…
