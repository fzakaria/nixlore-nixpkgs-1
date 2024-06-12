From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Wed, 12 Jun 2024 12:18:06 +0000
Message-ID: <319310.patch.31a1841a53c8@nixpkgs.nixlore.dev>
In-Reply-To: <319310@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310/commits/31a1841a53c88f5897c0795642efda090aeac069
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/n8n/default.nix  |    54 -
 .../networking/n8n/generate-dependencies.sh   |    21 -
 .../networking/n8n/node-composition.nix       |    17 -
 pkgs/applications/networking/n8n/node-env.nix |   689 -
 .../networking/n8n/node-packages.nix          | 13476 ----------------
 pkgs/applications/networking/n8n/package.json |     3 -
 pkgs/by-name/n8/n8n/package.nix               |    98 +
 pkgs/top-level/all-packages.nix               |     2 -
 8 files changed, 98 insertions(+), 14262 deletions(-)
 delete mode 100644 pkgs/applications/networking/n8n/default.nix
 delete mode 100755 pkgs/applications/networking/n8n/generate-dependencies.sh
 delete mode 100644 pkgs/applications/networking/n8n/node-composition.nix
 delete mode 100644 pkgs/applications/networking/n8n/node-env.nix
 delete mode 100644 pkgs/applications/networking/n8n/node-packages.nix
 delete mode 100644 pkgs/applications/networking/n8n/package.json
 create mode 100644 pkgs/by-name/n8/n8n/package.nix

[nixlore: this patch is 562936 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
diff --git a/pkgs/applications/networking/n8n/generate-dependencies.sh b/pkgs/applications/networking/n8n/generate-dependencies.sh
diff --git a/pkgs/applications/networking/n8n/node-composition.nix b/pkgs/applications/networking/n8n/node-composition.nix
diff --git a/pkgs/applications/networking/n8n/node-env.nix b/pkgs/applications/networking/n8n/node-env.nix
diff --git a/pkgs/applications/networking/n8n/node-packages.nix b/pkgs/applications/networking/n8n/node-packages.nix
diff --git a/pkgs/applications/networking/n8n/package.json b/pkgs/applications/networking/n8n/package.json
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/31a1841a53c88f5897c0795642efda090aeac069.patch
