From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mtcnn: update meta.description
Date: Mon, 07 Oct 2024 09:30:15 +0000
Message-ID: <347052.patch.ac767928f474@nixpkgs.nixlore.dev>
In-Reply-To: <347052@nixpkgs.nixlore.dev>
References: <347052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347052/commits/ac767928f474129e4dde0ecd86bb5a1099b532ab
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mtcnn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index 7c3db77e4c52..1c25eeab5e1f 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    description = "MTCNN face detection implementation for TensorFlow, as a PIP package";
+    description = "MTCNN face detection implementation for TensorFlow";
     homepage = "https://github.com/ipazc/mtcnn";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ derdennisop ];
