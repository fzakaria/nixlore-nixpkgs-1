From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! python3.pkgs.unicodeit: init at 0.7.5
Date: Thu, 12 Sep 2024 12:23:24 +0000
Message-ID: <341370.patch.ecc374f1c892@nixpkgs.nixlore.dev>
In-Reply-To: <341370@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370/commits/ecc374f1c892cb85e02ca374661402bd5b737888
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unicodeit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
index 2b6448c7477f..30372a2c8e83 100644
--- a/pkgs/development/python-modules/unicodeit/default.nix
+++ b/pkgs/development/python-modules/unicodeit/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     description = "Converts LaTeX tags to unicode";
     mainProgram = "unicodeit";
     homepage = "https://github.com/svenkreiss/unicodeit";
-    licenses = with lib.licenses; [
+    license = with lib.licenses; [
       lppl13c
       mit
     ];
