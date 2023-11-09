From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-comp: unstable-2023-10-04 -> unstable-2023-11-13
Date: Thu, 09 Nov 2023 22:14:09 +0000
Message-ID: <266539.patch.9b55166be1c3@nixpkgs.nixlore.dev>
In-Reply-To: <266539@nixpkgs.nixlore.dev>
References: <266539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266539/commits/9b55166be1c39311173b851d7a7acdefd5ff25f1
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cosmic/comp/Cargo.lock    | 5606 ----------------
 .../window-managers/cosmic/comp/default.nix   |   61 -
 pkgs/by-name/co/cosmic-comp/Cargo.lock        | 5647 +++++++++++++++++
 pkgs/by-name/co/cosmic-comp/package.nix       |   73 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 5720 insertions(+), 5669 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cosmic/comp/Cargo.lock
 delete mode 100644 pkgs/applications/window-managers/cosmic/comp/default.nix
 create mode 100644 pkgs/by-name/co/cosmic-comp/Cargo.lock
 create mode 100644 pkgs/by-name/co/cosmic-comp/package.nix

[nixlore: this patch is 294494 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/window-managers/cosmic/comp/Cargo.lock b/pkgs/applications/window-managers/cosmic/comp/Cargo.lock
diff --git a/pkgs/applications/window-managers/cosmic/comp/default.nix b/pkgs/applications/window-managers/cosmic/comp/default.nix
diff --git a/pkgs/by-name/co/cosmic-comp/Cargo.lock b/pkgs/by-name/co/cosmic-comp/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9b55166be1c39311173b851d7a7acdefd5ff25f1.patch
