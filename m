From: "Aaron Honeycutt" <aaron@system76.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-edit: unstable-2023-11-02 -> unstable-2023-11-29
Date: Fri, 01 Dec 2023 14:34:20 +0000
Message-ID: <271454.patch.acb5cc73030f@nixpkgs.nixlore.dev>
In-Reply-To: <271454@nixpkgs.nixlore.dev>
References: <271454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271454/commits/acb5cc73030f8a17911e240bebcf910744aafe71
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/cosmic-edit/Cargo.lock            | 5610 --------------
 .../editors/cosmic-edit/default.nix           |   76 -
 pkgs/by-name/co/cosmic-edit/Cargo.lock        | 6812 +++++++++++++++++
 pkgs/by-name/co/cosmic-edit/package.nix       |   97 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 6909 insertions(+), 5688 deletions(-)
 delete mode 100644 pkgs/applications/editors/cosmic-edit/Cargo.lock
 delete mode 100644 pkgs/applications/editors/cosmic-edit/default.nix
 create mode 100644 pkgs/by-name/co/cosmic-edit/Cargo.lock
 create mode 100644 pkgs/by-name/co/cosmic-edit/package.nix

[nixlore: this patch is 323445 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/cosmic-edit/Cargo.lock b/pkgs/applications/editors/cosmic-edit/Cargo.lock
diff --git a/pkgs/applications/editors/cosmic-edit/default.nix b/pkgs/applications/editors/cosmic-edit/default.nix
diff --git a/pkgs/by-name/co/cosmic-edit/Cargo.lock b/pkgs/by-name/co/cosmic-edit/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/acb5cc73030f8a17911e240bebcf910744aafe71.patch
