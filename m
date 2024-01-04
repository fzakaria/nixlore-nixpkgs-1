From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-settings: unstable-2023-10-26 -> unstable-2024-01-09
Date: Thu, 04 Jan 2024 15:52:51 +0000
Message-ID: <278723.patch.09aa366e5616@nixpkgs.nixlore.dev>
In-Reply-To: <278723@nixpkgs.nixlore.dev>
References: <278723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278723/commits/09aa366e5616ccbbb127021379d4ffa90aa39db4
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cosmic/settings/Cargo.lock                | 6214 -----------------
 .../cosmic/settings/default.nix               |   80 -
 pkgs/by-name/co/cosmic-settings/Cargo.lock    | 6042 ++++++++++++++++
 pkgs/by-name/co/cosmic-settings/package.nix   |   79 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 6121 insertions(+), 6296 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cosmic/settings/Cargo.lock
 delete mode 100644 pkgs/applications/window-managers/cosmic/settings/default.nix
 create mode 100644 pkgs/by-name/co/cosmic-settings/Cargo.lock
 create mode 100644 pkgs/by-name/co/cosmic-settings/package.nix

[nixlore: this patch is 318014 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/window-managers/cosmic/settings/Cargo.lock b/pkgs/applications/window-managers/cosmic/settings/Cargo.lock
diff --git a/pkgs/applications/window-managers/cosmic/settings/default.nix b/pkgs/applications/window-managers/cosmic/settings/default.nix
diff --git a/pkgs/by-name/co/cosmic-settings/Cargo.lock b/pkgs/by-name/co/cosmic-settings/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/09aa366e5616ccbbb127021379d4ffa90aa39db4.patch
