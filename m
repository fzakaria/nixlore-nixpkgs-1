From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatblade: 0.4.0 -> 0.6.2
Date: Thu, 15 Aug 2024 11:16:14 +0000
Message-ID: <334831.patch.f10b598eaf88@nixpkgs.nixlore.dev>
In-Reply-To: <334831@nixpkgs.nixlore.dev>
References: <334831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334831/commits/f10b598eaf88f5af44ba069014723449669ea9c3
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/chatblade/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/chatblade/default.nix b/pkgs/applications/misc/chatblade/default.nix
index a8d252adfb7d..5105abd271c6 100644
--- a/pkgs/applications/misc/chatblade/default.nix
+++ b/pkgs/applications/misc/chatblade/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "chatblade";
-  version = "0.4.0";
+  version = "0.6.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AjE+1MkSkZOtEUPKEPBKQ3n+aOB8cwsorBpL5skNskU=";
+    hash = "sha256-N4YzXOlD1ULhiHrqA6CLOwBStQSEbz8yqtOt5mCRWLQ=";
   };
 
   doCheck = false; # there are no tests
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication rec {
     openai
     platformdirs
     pygments
+    pylatexenc
     pyyaml
     regex
     requests
