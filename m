From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.sigstore-rekor-types: add bot-wxt1221 as maintainers
Date: Sun, 19 Jan 2025 09:16:28 +0000
Message-ID: <374983.patch.5aa4b7f13035@nixpkgs.nixlore.dev>
In-Reply-To: <374983@nixpkgs.nixlore.dev>
References: <374983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374983/commits/5aa4b7f130351c016a552436293ea5c2243b4558
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sigstore-rekor-types/default.nix      | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-rekor-types/default.nix b/pkgs/development/python-modules/sigstore-rekor-types/default.nix
index ba523fe259a1..d1a46c8b5d24 100644
--- a/pkgs/development/python-modules/sigstore-rekor-types/default.nix
+++ b/pkgs/development/python-modules/sigstore-rekor-types/default.nix
@@ -28,11 +28,14 @@ buildPythonPackage rec {
   # Module has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Python models for Rekor's API types";
     homepage = "https://github.com/trailofbits/sigstore-rekor-types";
     changelog = "https://github.com/trailofbits/sigstore-rekor-types/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      fab
+      bot-wxt1221
+    ];
   };
 }
