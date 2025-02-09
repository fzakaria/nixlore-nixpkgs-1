From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.cmake-extras: 1.7 -> 1.8
Date: Sun, 09 Feb 2025 13:30:20 +0000
Message-ID: <380514.r2604249032@nixpkgs.nixlore.dev>
In-Reply-To: <380514@nixpkgs.nixlore.dev>
References: <380514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380514#pullrequestreview-2604249032
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380514`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- net-cpp
- net-cpp.dev
- net-cpp.doc

  :white_check_mark: 89 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-messages
- ayatana-indicator-messages.dev
- ayatana-indicator-messages.devdoc
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- deltatouch
- libayatana-common
- libqtdbusmock
- libqtdbustest
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.cmake-extras
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- lomiri.gmenuharness
- lomiri.hfd-service
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-schemas
- lomiri.lomiri-session
- lomiri.lomiri-settings-components
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-ui-extras
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc
- persistent-cache-cpp
- persistent-cache-cpp.dev
- persistent-cache-cpp.doc
- process-cpp
- process-cpp.dev
- properties-cpp
- qmenumodel
- qmenumodel.dev
- ubports-click

Also checked the `.passthru.tests` of all graphical reverse deps. As mentioned earlier, `net-cpp` failure is preexisting.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
