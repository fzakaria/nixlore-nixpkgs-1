From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uv: add getchoo to maintainers
Date: Sat, 23 Nov 2024 02:01:52 +0000
Message-ID: <358291.patch.ad4afccc4faf@nixpkgs.nixlore.dev>
In-Reply-To: <358291@nixpkgs.nixlore.dev>
References: <358291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358291/commits/ad4afccc4fafc3707eb812c68408e77dadc695b0
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 837a7bf9759c..0bdb028122f6 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -75,7 +75,10 @@ python3Packages.buildPythonApplication rec {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      getchoo
+    ];
     mainProgram = "uv";
   };
 }
