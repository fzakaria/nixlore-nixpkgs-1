From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] cosmic-tasks -> tasks
Date: Wed, 03 Jul 2024 13:14:26 +0000
Message-ID: <324337.patch.d3aa234085a2@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/d3aa234085a258d3d6004266e2ebca2e81f1048e
X-GitHub-Login: arielhernandezmusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-tasks/Cargo.lock  | 6716 ----------------------
 pkgs/by-name/co/cosmic-tasks/package.nix |   99 -
 pkgs/by-name/ta/tasks/Cargo.lock         | 6716 ++++++++++++++++++++++
 pkgs/by-name/ta/tasks/package.nix        |   99 +
 pkgs/top-level/aliases.nix               |    1 +
 5 files changed, 6816 insertions(+), 6815 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-tasks/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-tasks/package.nix
 create mode 100644 pkgs/by-name/ta/tasks/Cargo.lock
 create mode 100644 pkgs/by-name/ta/tasks/package.nix

[nixlore: this patch is 349432 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/cosmic-tasks/Cargo.lock b/pkgs/by-name/co/cosmic-tasks/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
diff --git a/pkgs/by-name/ta/tasks/Cargo.lock b/pkgs/by-name/ta/tasks/Cargo.lock
diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d3aa234085a258d3d6004266e2ebca2e81f1048e.patch
