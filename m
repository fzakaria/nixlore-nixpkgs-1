From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glibc: 2.39-52 -> 2.40-36
Date: Sun, 15 Sep 2024 13:41:22 +0000
Message-ID: <342073.patch.5f04a666d3c3@nixpkgs.nixlore.dev>
In-Reply-To: <342073@nixpkgs.nixlore.dev>
References: <342073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342073/commits/5f04a666d3c39b2c13293c2e025722809917ad9f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://sourceware.org/pipermail/libc-announce/2024/000042.html
---
 .../libraries/glibc/2.39-master.patch         | 10857 ----------------
 .../libraries/glibc/2.40-master.patch         |  5127 ++++++++
 pkgs/development/libraries/glibc/common.nix   |    14 +-
 3 files changed, 5134 insertions(+), 10864 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.39-master.patch
 create mode 100644 pkgs/development/libraries/glibc/2.40-master.patch

[nixlore: this patch is 595182 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.39-master.patch b/pkgs/development/libraries/glibc/2.39-master.patch
diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5f04a666d3c39b2c13293c2e025722809917ad9f.patch
