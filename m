From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lomiri: Add calculator
Date: Sun, 07 Jul 2024 22:30:50 +0000
Message-ID: <325364.patch.08baeb4b3d66@nixpkgs.nixlore.dev>
In-Reply-To: <325364@nixpkgs.nixlore.dev>
References: <325364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325364/commits/08baeb4b3d66bf17a41e9b0c6e4e16d9ee99a4c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60f68545b1f685fb3d0555568fd2f9f1fa2922f9)
---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 5270ce5ce503..c2ce8adf0d3c 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -21,6 +21,7 @@ in {
         history-service
         libusermetrics
         lomiri
+        lomiri-calculator-app
         lomiri-download-manager
         lomiri-filemanager-app
         lomiri-polkit-agent
