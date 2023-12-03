From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: 1.210.1 -> 1.219.1; cleanup
Date: Sun, 03 Dec 2023 23:24:37 +0000
Message-ID: <271946.patch.bfcaf85bb667@nixpkgs.nixlore.dev>
In-Reply-To: <271946@nixpkgs.nixlore.dev>
References: <271946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271946/commits/bfcaf85bb667b3a25d25c27a7ee75ee9348f44e1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/Cargo.lock           | 10188 ++++++++++++++++
 pkgs/by-name/wi/windmill/package.nix          |   166 +
 .../wi/windmill/run.bash.config.proto.patch   |    41 +
 .../wi/windmill/run.go.config.proto.patch     |    34 +
 .../windmill/run.python3.config.proto.patch   |    34 +
 pkgs/by-name/wi/windmill/swagger-cli.patch    |    10 +
 pkgs/servers/windmill/Cargo.lock              |  9385 --------------
 pkgs/servers/windmill/default.nix             |   170 -
 .../windmill/run.bash.config.proto.patch      |    41 -
 .../windmill/run.go.config.proto.patch        |    34 -
 .../windmill/run.python3.config.proto.patch   |    34 -
 pkgs/servers/windmill/swagger-cli.patch       |    10 -
 pkgs/top-level/all-packages.nix               |     2 -
 13 files changed, 10473 insertions(+), 9676 deletions(-)
 create mode 100644 pkgs/by-name/wi/windmill/Cargo.lock
 create mode 100644 pkgs/by-name/wi/windmill/package.nix
 create mode 100644 pkgs/by-name/wi/windmill/run.bash.config.proto.patch
 create mode 100644 pkgs/by-name/wi/windmill/run.go.config.proto.patch
 create mode 100644 pkgs/by-name/wi/windmill/run.python3.config.proto.patch
 create mode 100644 pkgs/by-name/wi/windmill/swagger-cli.patch
 delete mode 100644 pkgs/servers/windmill/Cargo.lock
 delete mode 100644 pkgs/servers/windmill/default.nix
 delete mode 100644 pkgs/servers/windmill/run.bash.config.proto.patch
 delete mode 100644 pkgs/servers/windmill/run.go.config.proto.patch
 delete mode 100644 pkgs/servers/windmill/run.python3.config.proto.patch
 delete mode 100644 pkgs/servers/windmill/swagger-cli.patch

[nixlore: this patch is 497927 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/wi/windmill/Cargo.lock b/pkgs/by-name/wi/windmill/Cargo.lock
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
diff --git a/pkgs/by-name/wi/windmill/run.bash.config.proto.patch b/pkgs/by-name/wi/windmill/run.bash.config.proto.patch
diff --git a/pkgs/by-name/wi/windmill/run.go.config.proto.patch b/pkgs/by-name/wi/windmill/run.go.config.proto.patch
diff --git a/pkgs/by-name/wi/windmill/run.python3.config.proto.patch b/pkgs/by-name/wi/windmill/run.python3.config.proto.patch
diff --git a/pkgs/by-name/wi/windmill/swagger-cli.patch b/pkgs/by-name/wi/windmill/swagger-cli.patch
diff --git a/pkgs/servers/windmill/Cargo.lock b/pkgs/servers/windmill/Cargo.lock
diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
diff --git a/pkgs/servers/windmill/run.bash.config.proto.patch b/pkgs/servers/windmill/run.bash.config.proto.patch
diff --git a/pkgs/servers/windmill/run.go.config.proto.patch b/pkgs/servers/windmill/run.go.config.proto.patch
diff --git a/pkgs/servers/windmill/run.python3.config.proto.patch b/pkgs/servers/windmill/run.python3.config.proto.patch
diff --git a/pkgs/servers/windmill/swagger-cli.patch b/pkgs/servers/windmill/swagger-cli.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bfcaf85bb667b3a25d25c27a7ee75ee9348f44e1.patch
