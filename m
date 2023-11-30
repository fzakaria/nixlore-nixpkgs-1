From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexus: 3.52.0-01 -> 3.62.0-01
Date: Thu, 30 Nov 2023 06:16:05 +0000
Message-ID: <271120.patch.05f799126027@nixpkgs.nixlore.dev>
In-Reply-To: <271120@nixpkgs.nixlore.dev>
References: <271120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271120/commits/05f7991260271d0fa61fd9837144fc3b4b50b274
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nexus. On the way, move from binary based derivation to a
source-building derivation. This should allow for more flexibility in
the future, including allowing plugins to be built.
---
 .../repository-managers/nexus/default.nix     |  113 +-
 .../repository-managers/nexus/nexus-bin.patch |   48 -
 .../nexus/nexus-vm-opts.patch                 |   14 -
 .../tools/repository-managers/nexus/yarn.lock | 9299 +++++++++++++++++
 4 files changed, 9391 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
 delete mode 100644 pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch
 create mode 100644 pkgs/development/tools/repository-managers/nexus/yarn.lock

[nixlore: this patch is 453110 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
diff --git a/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch b/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
diff --git a/pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch b/pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch
diff --git a/pkgs/development/tools/repository-managers/nexus/yarn.lock b/pkgs/development/tools/repository-managers/nexus/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/05f7991260271d0fa61fd9837144fc3b4b50b274.patch
