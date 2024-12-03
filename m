From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] materialize: move to by-name
Date: Tue, 03 Dec 2024 18:04:54 +0000
Message-ID: <361500.patch.0809ab66023a@nixpkgs.nixlore.dev>
In-Reply-To: <361500@nixpkgs.nixlore.dev>
References: <361500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361500/commits/0809ab66023a80d45328f4f3b23f954b13b4887b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialize/Cargo.lock    | 10042 ++++++++++++++++++++
 pkgs/by-name/ma/materialize/npm_deps.nix  |    62 +
 pkgs/by-name/ma/materialize/package.nix   |   187 +
 pkgs/servers/sql/materialize/Cargo.lock   | 10042 --------------------
 pkgs/servers/sql/materialize/default.nix  |   196 -
 pkgs/servers/sql/materialize/npm_deps.nix |    62 -
 pkgs/top-level/all-packages.nix           |     5 -
 7 files changed, 10291 insertions(+), 10305 deletions(-)
 create mode 100644 pkgs/by-name/ma/materialize/Cargo.lock
 create mode 100644 pkgs/by-name/ma/materialize/npm_deps.nix
 create mode 100644 pkgs/by-name/ma/materialize/package.nix
 delete mode 100644 pkgs/servers/sql/materialize/Cargo.lock
 delete mode 100644 pkgs/servers/sql/materialize/default.nix
 delete mode 100644 pkgs/servers/sql/materialize/npm_deps.nix

[nixlore: this patch is 464371 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ma/materialize/Cargo.lock b/pkgs/by-name/ma/materialize/Cargo.lock
diff --git a/pkgs/by-name/ma/materialize/npm_deps.nix b/pkgs/by-name/ma/materialize/npm_deps.nix
diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
diff --git a/pkgs/servers/sql/materialize/Cargo.lock b/pkgs/servers/sql/materialize/Cargo.lock
diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
diff --git a/pkgs/servers/sql/materialize/npm_deps.nix b/pkgs/servers/sql/materialize/npm_deps.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0809ab66023a80d45328f4f3b23f954b13b4887b.patch
