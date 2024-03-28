From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] halloy: migrate to pkgs/by-name
Date: Thu, 28 Mar 2024 23:47:25 +0000
Message-ID: <299869.patch.e2c073711f32@nixpkgs.nixlore.dev>
In-Reply-To: <299869@nixpkgs.nixlore.dev>
References: <299869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299869/commits/e2c073711f324ade294896ad4265ad9cd500e404
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/halloy/Cargo.lock          | 4942 -----------------
 .../networking/irc/halloy/default.nix         |   97 -
 pkgs/by-name/ha/halloy/Cargo.lock             | 4942 +++++++++++++++++
 pkgs/by-name/ha/halloy/package.nix            |   97 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 5039 insertions(+), 5041 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/halloy/Cargo.lock
 delete mode 100644 pkgs/applications/networking/irc/halloy/default.nix
 create mode 100644 pkgs/by-name/ha/halloy/Cargo.lock
 create mode 100644 pkgs/by-name/ha/halloy/package.nix

[nixlore: this patch is 263857 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/irc/halloy/Cargo.lock b/pkgs/applications/networking/irc/halloy/Cargo.lock
diff --git a/pkgs/applications/networking/irc/halloy/default.nix b/pkgs/applications/networking/irc/halloy/default.nix
diff --git a/pkgs/by-name/ha/halloy/Cargo.lock b/pkgs/by-name/ha/halloy/Cargo.lock
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e2c073711f324ade294896ad4265ad9cd500e404.patch
