From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-toolkit: 1.3.5100 -> 1.3.5110
Date: Sat, 11 Jan 2025 21:48:45 +0000
Message-ID: <373005.r2545296826@nixpkgs.nixlore.dev>
In-Reply-To: <373005@nixpkgs.nixlore.dev>
References: <373005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373005#pullrequestreview-2545296826
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373005`

---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- deltatouch
- libayatana-common
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.morph-browser
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.telephony-service
- lomiri.teleports

---

Also ran all of the `.passthru.tests` of the affected packages and skimmed over the results of the graphical VM tests. LGTM.

@r-ryantm said in the OP that `ayatana-indicator-session` fails, but it builds fine for me. Tried afew rebuilds with high thread counts, and one with just 1, and I couldn't get it to fail on my machine. It builds fine on Hydra, and there's no log attached to the failure, so hard to say what went wrong. :woman_shrugging:

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
