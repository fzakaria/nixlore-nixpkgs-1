From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_[Backport_release-24.11]_patchelfUnstable:_0.18.0-u?= =?utf-8?q?nstable-2024-06-15_->_0.18.0-unstable-2025-=E2=80=A6?=
Date: Thu, 10 Apr 2025 19:00:12 +0000
Message-ID: <397779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397779
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/371776, prerequisite for https://github.com/NixOS/nixpkgs/pull/397744.

Auto-backport failed, because the base version of patchelfUnstable on 24.11 happened to be older than when https://github.com/NixOS/nixpkgs/pull/371776 was created.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397779
base-commit: f9ebe33a928b5d529c895202263a5ce46bdf12f7
