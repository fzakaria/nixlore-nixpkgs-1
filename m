From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: 14.1.0 -> 14.2.0
Date: Fri, 24 Jan 2025 14:15:33 +0000
Message-ID: <376395.patch.bd3855728cbc@nixpkgs.nixlore.dev>
In-Reply-To: <376395@nixpkgs.nixlore.dev>
References: <376395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376395/commits/bd3855728cbc904c26fad741c159e1d9f8cbf679
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/versions.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
index 1fb6003ea257..103e47e7fb87 100644
--- a/pkgs/applications/science/math/mathematica/versions.nix
+++ b/pkgs/applications/science/math/mathematica/versions.nix
@@ -8,6 +8,20 @@
 
 let
   versions = [
+    {
+      version = "14.2.0";
+      lang = "en";
+      language = "English";
+      sha256 = "sha256-wIuyWufKuchPl7phCxVM9vIIkjUHfRxIECfDyGJliqs=";
+      installer = "Wolfram_14.2.0_LIN.sh";
+    }
+    {
+      version = "14.2.0";
+      lang = "en";
+      language = "English";
+      sha256 = "sha256-wY6acGoUc7y22enSi7RrcRFLvvPGaeYTta4yWExlXho=";
+      installer = "Wolfram_14.2.0_LIN_Bndl.sh";
+    }
     {
       version = "14.1.0";
       lang = "en";
