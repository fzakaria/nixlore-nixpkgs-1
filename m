From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-tasks -> tasks
Date: Thu, 04 Jul 2024 10:13:53 +0000
Message-ID: <324528.patch.b7aa573309f0@nixpkgs.nixlore.dev>
In-Reply-To: <324528@nixpkgs.nixlore.dev>
References: <324528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324528/commits/b7aa573309f0950808caf7ca2c1b442783e5f121
X-GitHub-Login: GaetanLepage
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/b7aa573309f0950808caf7ca2c1b442783e5f121.patch
