From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverless: use buildNpmPackage
Date: Wed, 29 Nov 2023 21:26:24 +0000
Message-ID: <271034.patch.64502c3e0916@nixpkgs.nixlore.dev>
In-Reply-To: <271034@nixpkgs.nixlore.dev>
References: <271034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271034/commits/64502c3e091692b4cecbfdf7936d402c2ab67dcb
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serverless/package-lock.json  | 13752 ++++++++++++++++
 pkgs/by-name/se/serverless/package.nix        |    33 +
 pkgs/development/node-packages/aliases.nix    |     1 +
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           |   705 -
 5 files changed, 13786 insertions(+), 706 deletions(-)
 create mode 100644 pkgs/by-name/se/serverless/package-lock.json
 create mode 100644 pkgs/by-name/se/serverless/package.nix

[nixlore: this patch is 558275 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/se/serverless/package-lock.json b/pkgs/by-name/se/serverless/package-lock.json
diff --git a/pkgs/by-name/se/serverless/package.nix b/pkgs/by-name/se/serverless/package.nix
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/64502c3e091692b4cecbfdf7936d402c2ab67dcb.patch
