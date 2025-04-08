From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual: 2.1.2 -> 3.0.1
Date: Tue, 08 Apr 2025 09:08:11 +0000
Message-ID: <397045.patch.b04d186f3d91@nixpkgs.nixlore.dev>
In-Reply-To: <397045@nixpkgs.nixlore.dev>
References: <397045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397045/commits/b04d186f3d91af265e639130d77bfca8c86f2cf8
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 2dcdda0f152b..250f020d53bd 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "textual";
-  version = "2.1.2";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "textual";
     tag = "v${version}";
-    hash = "sha256-VKo1idLu5sYGtuK8yZzVE6QrrMOciYIesbGVlqzNjfk=";
+    hash = "sha256-I7s3xKWO4PSUEmpQ+TFsH809rGmn72J/3+n8QkTmT1k=";
   };
 
   build-system = [ poetry-core ];
