From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inform: 1.33 -> 1.34
Date: Sun, 18 May 2025 22:31:55 +0000
Message-ID: <408532.patch.dbd918464846@nixpkgs.nixlore.dev>
In-Reply-To: <408532@nixpkgs.nixlore.dev>
References: <408532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408532/commits/dbd91846484641da4c3ff51de1aa50fcdf19a164
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inform/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
index ba25c90f66db..4c00022796cf 100644
--- a/pkgs/development/python-modules/inform/default.nix
+++ b/pkgs/development/python-modules/inform/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "inform";
-  version = "1.33";
+  version = "1.34";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "KenKundert";
     repo = "inform";
     tag = "v${version}";
-    hash = "sha256-YX+YT3pocauIAsxsfIM+TchiXYMGYVwiE84NnXoZDqQ=";
+    hash = "sha256-s4aaCCRwAUL/rISLNEEYfbXnNTS7MeQ1DfjRK1EPk6U=";
   };
 
   nativeBuildInputs = [ flit-core ];
@@ -54,7 +54,7 @@ buildPythonPackage rec {
       allow you to simply and cleanly print different types of messages.
     '';
     homepage = "https://inform.readthedocs.io";
-    changelog = "https://github.com/KenKundert/inform/blob/v${version}/doc/releases.rst";
+    changelog = "https://github.com/KenKundert/inform/blob/${src.tag}/doc/releases.rst";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ jeremyschlatter ];
   };
