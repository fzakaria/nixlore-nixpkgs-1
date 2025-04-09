From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow: update homepage
Date: Wed, 09 Apr 2025 11:56:42 +0000
Message-ID: <397344.patch.e131f00232fd@nixpkgs.nixlore.dev>
In-Reply-To: <397344@nixpkgs.nixlore.dev>
References: <397344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397344/commits/e131f00232fd45105837095659392dad79f7def9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 4384c6ad2f27..44df3082ea47 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -134,7 +134,7 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    homepage = "https://python-pillow.org";
+    homepage = "https://python-pillow.github.io/";
     changelog = "https://pillow.readthedocs.io/en/stable/releasenotes/${version}.html";
     description = "Friendly PIL fork (Python Imaging Library)";
     longDescription = ''
