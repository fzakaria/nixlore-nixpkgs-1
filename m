From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-applets: move to pkgs/by-name
Date: Tue, 14 Nov 2023 15:56:36 +0000
Message-ID: <267478.patch.4e0aeaed9215@nixpkgs.nixlore.dev>
In-Reply-To: <267478@nixpkgs.nixlore.dev>
References: <267478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267478/commits/4e0aeaed9215004f6d6566c7eebac747f9119196
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cosmic/applets/Cargo.lock | 5838 -----------------
 .../cosmic/applets/default.nix                |   62 -
 pkgs/by-name/co/cosmic-applets/Cargo.lock     | 5838 +++++++++++++++++
 pkgs/by-name/co/cosmic-applets/package.nix    |   62 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 5900 insertions(+), 5902 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cosmic/applets/Cargo.lock
 delete mode 100644 pkgs/applications/window-managers/cosmic/applets/default.nix
 create mode 100644 pkgs/by-name/co/cosmic-applets/Cargo.lock
 create mode 100644 pkgs/by-name/co/cosmic-applets/package.nix

[nixlore: this patch is 300619 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/window-managers/cosmic/applets/Cargo.lock b/pkgs/applications/window-managers/cosmic/applets/Cargo.lock
diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
diff --git a/pkgs/by-name/co/cosmic-applets/Cargo.lock b/pkgs/by-name/co/cosmic-applets/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4e0aeaed9215004f6d6566c7eebac747f9119196.patch
