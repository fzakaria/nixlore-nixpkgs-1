From: "Ivan Kirilov Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add package to pkgs/by-name
Date: Sat, 18 May 2024 17:51:00 +0000
Message-ID: <312706.patch.4da7f8c48fd8@nixpkgs.nixlore.dev>
In-Reply-To: <312706@nixpkgs.nixlore.dev>
References: <312706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312706/commits/4da7f8c48fd8de47822f7695a686e23a0113f260
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solid-server/generate.sh      |    8 +
 .../solid-server/node-packages-generated.nix  | 5208 +++++++++++++++++
 .../so/solid-server/node-packages.json        |    3 +
 .../by-name/so/solid-server/node-packages.nix |   17 +
 pkgs/by-name/so/solid-server/package.nix      |   19 +
 pkgs/servers/solid-server/default.nix         |   19 -
 pkgs/servers/solid-server/generate.sh         |    8 -
 .../solid-server/node-packages-generated.nix  | 5208 -----------------
 pkgs/servers/solid-server/node-packages.json  |    3 -
 pkgs/servers/solid-server/node-packages.nix   |   17 -
 pkgs/top-level/all-packages.nix               |    2 -
 11 files changed, 5255 insertions(+), 5257 deletions(-)
 create mode 100755 pkgs/by-name/so/solid-server/generate.sh
 create mode 100644 pkgs/by-name/so/solid-server/node-packages-generated.nix
 create mode 100644 pkgs/by-name/so/solid-server/node-packages.json
 create mode 100644 pkgs/by-name/so/solid-server/node-packages.nix
 create mode 100644 pkgs/by-name/so/solid-server/package.nix
 delete mode 100644 pkgs/servers/solid-server/default.nix
 delete mode 100755 pkgs/servers/solid-server/generate.sh
 delete mode 100644 pkgs/servers/solid-server/node-packages-generated.nix
 delete mode 100644 pkgs/servers/solid-server/node-packages.json
 delete mode 100644 pkgs/servers/solid-server/node-packages.nix

[nixlore: this patch is 471400 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/so/solid-server/generate.sh b/pkgs/by-name/so/solid-server/generate.sh
diff --git a/pkgs/by-name/so/solid-server/node-packages-generated.nix b/pkgs/by-name/so/solid-server/node-packages-generated.nix
diff --git a/pkgs/by-name/so/solid-server/node-packages.json b/pkgs/by-name/so/solid-server/node-packages.json
diff --git a/pkgs/by-name/so/solid-server/node-packages.nix b/pkgs/by-name/so/solid-server/node-packages.nix
diff --git a/pkgs/by-name/so/solid-server/package.nix b/pkgs/by-name/so/solid-server/package.nix
diff --git a/pkgs/servers/solid-server/default.nix b/pkgs/servers/solid-server/default.nix
diff --git a/pkgs/servers/solid-server/generate.sh b/pkgs/servers/solid-server/generate.sh
diff --git a/pkgs/servers/solid-server/node-packages-generated.nix b/pkgs/servers/solid-server/node-packages-generated.nix
diff --git a/pkgs/servers/solid-server/node-packages.json b/pkgs/servers/solid-server/node-packages.json
diff --git a/pkgs/servers/solid-server/node-packages.nix b/pkgs/servers/solid-server/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4da7f8c48fd8de47822f7695a686e23a0113f260.patch
