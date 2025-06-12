From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdutils: 1.6.0 -> 1.7.0
Date: Thu, 12 Jun 2025 14:12:16 +0000
Message-ID: <416155.patch.a931cada2acc@nixpkgs.nixlore.dev>
In-Reply-To: <416155@nixpkgs.nixlore.dev>
References: <416155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416155/commits/a931cada2accd466661b9af8b7f170ebbfddb8a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdutils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
index d6ff38e1a6ed..e013a28de491 100644
--- a/pkgs/development/python-modules/mdutils/default.nix
+++ b/pkgs/development/python-modules/mdutils/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "mdutils";
-  version = "1.6.0";
+  version = "1.7.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "didix21";
     repo = "mdutils";
     tag = "v${version}";
-    hash = "sha256-xF6z63CjL/qSBQsm/fSTQhwpg9yJU4qrY06cjn1PbCk=";
+    hash = "sha256-3/rqcRdyReQnllgVe0/KzwpcFdgHN0K6afisV4dj+Y8=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
@@ -31,7 +31,7 @@ buildPythonPackage rec {
       this way, mdutils will make things easy for creating Markdown files.
     '';
     homepage = "https://github.com/didix21/mdutils";
-    changelog = "https://github.com/didix21/mdutils/releases/tag/v${version}";
+    changelog = "https://github.com/didix21/mdutils/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ azahi ];
   };
