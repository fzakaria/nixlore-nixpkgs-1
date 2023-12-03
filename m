From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-settings: unstable-2023-10-26 -> unstable-2023-12-02
Date: Sun, 03 Dec 2023 03:28:27 +0000
Message-ID: <271804.patch.404bc2a20337@nixpkgs.nixlore.dev>
In-Reply-To: <271804@nixpkgs.nixlore.dev>
References: <271804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271804/commits/404bc2a20337009f2a74783fb90f27ab215a165c
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cosmic/settings/Cargo.lock                | 6214 -----------------
 .../cosmic/settings/default.nix               |   80 -
 pkgs/by-name/co/cosmic-settings/Cargo.lock    | 6159 ++++++++++++++++
 pkgs/by-name/co/cosmic-settings/package.nix   |   80 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 6239 insertions(+), 6296 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cosmic/settings/Cargo.lock
 delete mode 100644 pkgs/applications/window-managers/cosmic/settings/default.nix
 create mode 100644 pkgs/by-name/co/cosmic-settings/Cargo.lock
 create mode 100644 pkgs/by-name/co/cosmic-settings/package.nix

[nixlore: this patch is 321213 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/window-managers/cosmic/settings/Cargo.lock b/pkgs/applications/window-managers/cosmic/settings/Cargo.lock
diff --git a/pkgs/applications/window-managers/cosmic/settings/default.nix b/pkgs/applications/window-managers/cosmic/settings/default.nix
diff --git a/pkgs/by-name/co/cosmic-settings/Cargo.lock b/pkgs/by-name/co/cosmic-settings/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/404bc2a20337009f2a74783fb90f27ab215a165c.patch
