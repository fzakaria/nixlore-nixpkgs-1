From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysensors: update homepage
Date: Sat, 04 Jan 2025 16:44:24 +0000
Message-ID: <370896.patch.569425b7d8a3@nixpkgs.nixlore.dev>
In-Reply-To: <370896@nixpkgs.nixlore.dev>
References: <370896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370896/commits/569425b7d8a34f1240801bd48f0c462c9794edf7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysensors/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysensors/default.nix b/pkgs/development/python-modules/pysensors/default.nix
index 650b0140f4c7..8f09a6e19aed 100644
--- a/pkgs/development/python-modules/pysensors/default.nix
+++ b/pkgs/development/python-modules/pysensors/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage {
   meta = with lib; {
     maintainers = with maintainers; [ guibou ];
     description = "Easy hardware health monitoring in Python for Linux systems";
-    homepage = "https://pysensors.readthedocs.org";
+    homepage = "https://bastienleonard.github.io/pysensors/";
     license = licenses.bsd2;
     platforms = platforms.linux;
   };
