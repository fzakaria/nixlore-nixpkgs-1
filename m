From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tornado: distinguish tags from branches with refs/tags/
Date: Tue, 03 Dec 2024 13:44:53 +0000
Message-ID: <361455.patch.a4e40261c4ac@nixpkgs.nixlore.dev>
In-Reply-To: <361455@nixpkgs.nixlore.dev>
References: <361455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361455/commits/a4e40261c4acbb333afd18440def558f22def762
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2af36816bf951248f2a8b4b5dea56311f6b8802e)
---
 pkgs/development/python-modules/tornado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 2a5c06f5ab38..14330d5cb710 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tornadoweb";
     repo = "tornado";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-vWiTLKL5gzrf3J6T3u8I1HHg5Ww0sf5ybSbZX6G3UXM=";
   };
 
