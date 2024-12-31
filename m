From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.*: Add mesa.llvmpipeHook, re-allow affected test(s)
Date: Tue, 31 Dec 2024 09:06:03 +0000
Message-ID: <369525.c2566264401@nixpkgs.nixlore.dev>
In-Reply-To: <369525@nixpkgs.nixlore.dev>
References: <369525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369525#issuecomment-2566264401
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - :x: 1 package failed to build:
>   - ayatana-indicator-sound

Do you have a log for this? Builds fine for me.

Also:

> - :white_check_mark: 41 packages built:
>   - …
>   - sqlitestudio

Where does that rebuild come from? `sqlitestudio` doesn't seem to pull in anything from `lomiri`, nor anything Ayatana related. And it didn't get rebuilt on my end…?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369525`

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
