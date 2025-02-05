From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] glibc: 2.40-66 -> 2.42-47
Date: Wed, 05 Feb 2025 08:58:01 +0000
Message-ID: <379542.patch.190f166df85b@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542/commits/190f166df85b5d9bbcb18afd7b65fe1b96301bb1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcements:
* https://lists.gnu.org/archive/html/info-gnu/2025-01/msg00014.html
* https://lists.gnu.org/archive/html/info-gnu/2025-07/msg00011.html
---
 ...l-usage-of-BASH-or-BASH-in-installed.patch |    38 +-
 .../libraries/glibc/2.40-master.patch         | 43310 ----------------
 .../libraries/glibc/2.42-master.patch         |  5372 ++
 pkgs/development/libraries/glibc/common.nix   |    23 +-
 4 files changed, 5398 insertions(+), 43345 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.40-master.patch
 create mode 100644 pkgs/development/libraries/glibc/2.42-master.patch

[nixlore: this patch is 1639306 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/2.42-master.patch b/pkgs/development/libraries/glibc/2.42-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/190f166df85b5d9bbcb18afd7b65fe1b96301bb1.patch
