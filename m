From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-action-api: 1.1.3 -> 1.2.0
Date: Sat, 12 Apr 2025 15:39:27 +0000
Message-ID: <394904.c2798879192@nixpkgs.nixlore.dev>
In-Reply-To: <394904@nixpkgs.nixlore.dev>
References: <394904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394904#issuecomment-2798879192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394904`

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- lomiri.lomiri-action-api
- lomiri.lomiri-action-api.dev
- lomiri.lomiri-action-api.doc
- lomiri.lomiri-camera-app
- lomiri.lomiri-mediaplayer-app
- lomiri.morph-browser
- lomiri.morph-browser.doc

---

`nixosTests.lomiri.*` OCR is having issues finding the terminal on my hardware, but that doesn't seem related to the PR since the terminal doesn't depend on this package. All other `.passthru.tests` pass fine.
