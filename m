From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-download-manager: Fix compatibility with glog 0.7.x
Date: Tue, 21 Jan 2025 16:58:51 +0000
Message-ID: <375360.c2605272606@nixpkgs.nixlore.dev>
In-Reply-To: <375360@nixpkgs.nixlore.dev>
References: <375360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375360#issuecomment-2605272606
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375360`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev

  :white_check_mark: 16 packages built:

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
- lomiri.lomiri-mediaplayer-app
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.teleports

---

- `lomiri.lomiri-sessions` -> `lomiri.lomiri` -> `lomiri.lomiri-system-settings` -> `lomiri.lomiri-system-settings-unwrapped` -> `lomiri.trust-store`: #375363
- With #375365, all `.passthru.tests` pass
