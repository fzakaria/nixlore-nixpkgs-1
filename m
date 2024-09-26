From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.05] emacs: do not allow webkitgtk on Emacs >= 30
Date: Thu, 26 Sep 2024 21:28:32 +0000
Message-ID: <344740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344740
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An incompatibility with newer versions of webkit2gtk was revealed
upstream (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html).

(cherry picked from commit a755ead8efa1716cf72cdbe552835270281d65a6)

Backport of https://github.com/NixOS/nixpkgs/pull/344631

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344740
base-commit: 7bd0461b6d5ed20ee507a106faffb5cede26b11c
