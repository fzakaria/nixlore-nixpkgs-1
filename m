From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onionshare: add dotlambda to maintainers
Date: Sat, 14 Jun 2025 02:37:14 +0000
Message-ID: <416575.patch.122fa0f11e13@nixpkgs.nixlore.dev>
In-Reply-To: <416575@nixpkgs.nixlore.dev>
References: <416575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416575/commits/122fa0f11e13361712f95c6c0b11066b63546e8d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionshare/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index 7d16901ec98c..c89b96408b0b 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -135,7 +135,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://onionshare.org/";
     changelog = "https://github.com/onionshare/onionshare/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ bbjubjub ];
+    maintainers = with lib.maintainers; [
+      bbjubjub
+      dotlambda
+    ];
     mainProgram = "onionshare-cli";
   };
 }
