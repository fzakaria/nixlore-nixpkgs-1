From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.1.3 -> 25.1.4
Date: Thu, 19 Jun 2025 06:15:35 +0000
Message-ID: <418027.c2986766829@nixpkgs.nixlore.dev>
In-Reply-To: <418027@nixpkgs.nixlore.dev>
References: <418027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418027#issuecomment-2986766829
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418027`
Commit: `eef3a0fe9a1efbb1ce2a748bbfd482e966491db5`

---
### `x86_64-linux`

  :x: 46 packages failed to build:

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
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- openscad-unstable

  :white_check_mark: 19 packages built:

- mesa_i686 (driversi686Linux.mesa)
- mesa_i686.cross_tools (driversi686Linux.mesa.cross_tools)
- mesa_i686.debug (driversi686Linux.mesa.debug)
- mesa_i686.opencl (driversi686Linux.mesa.opencl)
- mesa_i686.spirv2dxil (driversi686Linux.mesa.spirv2dxil)
- grayjay
- mesa
- mesa.cross_tools
- mesa.debug
- mesa.opencl
- mesa.spirv2dxil
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- sideswap
- sideswap.debug
- sideswap.pubcache
- xorg.xf86videovmware

---

Error logs: `x86_64-linux`

lomiri.lomiri-ui-toolkit
<pre>  inversemousearea
  performance
  qquick_image_extension
  recreateview
  touchregistry
  tst_label13.qml
  tst_listitem_focus_bug.13.qml
  tst_scrollbar.13.qml
  tst_shortcuts.13.qml
  tst_tabbar.11.qml
  tst_tabs_with_repeater.11.qml
  tst_tabs_with_repeater.DEPRECATED_TOOLBAR.11.qml
  tst_textinput_touch.SEGFAULT.11.qml

Woot! Known problematic tests passed!
Consider removing these from ERROR_EXCEPTIONS/EXCEPTIONS in tests/checkresults.sh!
  tst_slotslayout.13.qml

make check in virtual frame buffer failed...
Tail of xvfb-run output:</pre>
