From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghidra-with-extensions: add ivyfanchiang as maintainer
Date: Fri, 07 Feb 2025 07:35:25 +0000
Message-ID: <380020.patch.178845f8e455@nixpkgs.nixlore.dev>
In-Reply-To: <380020@nixpkgs.nixlore.dev>
References: <380020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380020/commits/178845f8e455576b13c6c4185adc71c631fc04b9
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build-extension.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
index 652b7bcdf8bf..a677879f8a39 100644
--- a/pkgs/tools/security/ghidra/build-extension.nix
+++ b/pkgs/tools/security/ghidra/build-extension.nix
@@ -12,7 +12,12 @@ let
     oldMeta:
     oldMeta
     // {
-      maintainers = (oldMeta.maintainers or [ ]) ++ (with lib.maintainers; [ vringar ]);
+      maintainers =
+        (oldMeta.maintainers or [ ])
+        ++ (with lib.maintainers; [
+          vringar
+          ivyfanchiang
+        ]);
       platforms = oldMeta.platforms or ghidra.meta.platforms;
     };
 
