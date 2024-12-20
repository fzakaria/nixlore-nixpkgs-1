From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 0.43.6 -> 0.44.5
Date: Fri, 20 Dec 2024 19:50:30 +0000
Message-ID: <366914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366914
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [Agent Improvements, Yolo Mode, Cursor Tab UpdateRolling](https://www.cursor.com/changelog/agent-improvements-yolo-mode-cursor-tab-update)

* Agent sees terminal exit codes, can run commands in the background, and commands are now editable
* Agent reads linter errors to automatically fix issues
* With Yolo Mode, the agent can auto-run terminal commands
* @docs, @git, @web, and @folder are now available in the agent
* Agent auto-saves changes to disk
* Agent can decide to edit multiple locations in parallel
* Agent can reapply edits with a smarter apply model
* Composer changes and checkpoints are now persisted across reloads
* Cursor Tab can make larger edits at a time
* Better UX to review changes in Composer
* 4o Support for Agent
* Cheaper and faster Bug Finding Model

### Bug Fixes:

* Fixed edge case where Cursor Tab crashed
* Fixed stuck on generating bug in chat/composer
* Composer no longer looks at files that were deleted
* Fixed code selection edge-case for chat/apply
* Cursor starts up faster

_Generated with maintainers/scripts/update.nix_

## Checks performed
[x] Built on linux-x86_64
[x] Ran binary and confirmed version
[x] Passes `nixpkgs-review` (only package affected)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366914
base-commit: dbbaf900fa3ce9a92cc0d59a592bcb898364c5bb
