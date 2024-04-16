From: "jhart" <services.jhart@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add apache ballista package
Date: Tue, 16 Apr 2024 19:24:12 +0000
Message-ID: <304612.patch.ccc9e65a70f6@nixpkgs.nixlore.dev>
In-Reply-To: <304612@nixpkgs.nixlore.dev>
References: <304612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304612/commits/ccc9e65a70f6bd70389a5fb74fbb6f12b6f23375
X-GitHub-Login: jhartma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/ballista/Cargo.lock    | 5436 -----------------
 .../networking/cluster/ballista/default.nix   |   67 -
 pkgs/by-name/ba/ballista/Cargo.lock           | 5436 +++++++++++++++++
 pkgs/by-name/ba/ballista/package.nix          |   67 +
 pkgs/top-level/all-packages.nix               |    2 +-
 5 files changed, 5504 insertions(+), 5504 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/ballista/Cargo.lock
 delete mode 100644 pkgs/applications/networking/cluster/ballista/default.nix
 create mode 100644 pkgs/by-name/ba/ballista/Cargo.lock
 create mode 100644 pkgs/by-name/ba/ballista/package.nix

[nixlore: this patch is 275981 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/ballista/Cargo.lock b/pkgs/applications/networking/cluster/ballista/Cargo.lock
diff --git a/pkgs/applications/networking/cluster/ballista/default.nix b/pkgs/applications/networking/cluster/ballista/default.nix
diff --git a/pkgs/by-name/ba/ballista/Cargo.lock b/pkgs/by-name/ba/ballista/Cargo.lock
diff --git a/pkgs/by-name/ba/ballista/package.nix b/pkgs/by-name/ba/ballista/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ccc9e65a70f6bd70389a5fb74fbb6f12b6f23375.patch
