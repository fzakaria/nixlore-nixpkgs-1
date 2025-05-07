From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] catspeak: add mainProgram
Date: Wed, 07 May 2025 14:01:39 +0000
Message-ID: <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932/commits/c98a2e11a96fa58c8b74e6136e3d4a9448026e1c
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/ca/catspeak/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
index 371fc8ccc52c..8c5bae155fd6 100644
--- a/pkgs/by-name/ca/catspeak/package.nix
+++ b/pkgs/by-name/ca/catspeak/package.nix
@@ -22,6 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/SchweGELBin/catspeak";
     changelog = "https://github.com/SchweGELBin/catspeak/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
+    mainProgram = "catspeak";
     maintainers = with lib.maintainers; [ SchweGELBin ];
   };
 })
