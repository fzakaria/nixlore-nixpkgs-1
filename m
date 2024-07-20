From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] [squashme] do the requested changes
Date: Sat, 20 Jul 2024 04:35:51 +0000
Message-ID: <328582.patch.9dbd5a9a9db3@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/9dbd5a9a9db3498d192ac25d0d1b75f04b5a5784
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/bootstrap-files/README.md |    6 +-
 .../bootstrap-files/refresh-tarballs.bash     |    2 +
 .../freebsd/bootstrap-files-spurious.txt      | 5229 -----------------
 pkgs/stdenv/freebsd/bootstrap-files.nix       |  105 -
 .../x86_64-unknown-freebsd.nix                |   13 +
 .../freebsd/bootstrap-tools-spurious.txt      | 3909 ++++++++++++
 pkgs/stdenv/freebsd/default.nix               |   33 +-
 .../freebsd/make-bootstrap-tools-cross.nix    |   22 +
 pkgs/stdenv/freebsd/make-bootstrap-tools.nix  |  102 +
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh |    2 +-
 pkgs/top-level/all-packages.nix               |    2 +
 pkgs/top-level/release-cross.nix              |   17 +-
 pkgs/top-level/release.nix                    |    9 +
 13 files changed, 4086 insertions(+), 5365 deletions(-)
 delete mode 100644 pkgs/stdenv/freebsd/bootstrap-files-spurious.txt
 delete mode 100644 pkgs/stdenv/freebsd/bootstrap-files.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt
 create mode 100644 pkgs/stdenv/freebsd/make-bootstrap-tools-cross.nix
 create mode 100644 pkgs/stdenv/freebsd/make-bootstrap-tools.nix

[nixlore: this patch is 308078 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/bootstrap-files/README.md b/maintainers/scripts/bootstrap-files/README.md
diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
diff --git a/pkgs/stdenv/freebsd/bootstrap-files-spurious.txt b/pkgs/stdenv/freebsd/bootstrap-files-spurious.txt
diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
diff --git a/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt b/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools-cross.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools-cross.nix
diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9dbd5a9a9db3498d192ac25d0d1b75f04b5a5784.patch
