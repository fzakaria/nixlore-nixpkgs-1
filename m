From: "Javi Merino" <merino.jav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.jira: use build-system and dependencies
Date: Mon, 10 Feb 2025 14:16:35 +0000
Message-ID: <380909.patch.8b4b5dbefc54@nixpkgs.nixlore.dev>
In-Reply-To: <380909@nixpkgs.nixlore.dev>
References: <380909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380909/commits/8b4b5dbefc546e6bab9fe64728b8ce2af33473d5
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jira/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jira/default.nix b/pkgs/development/python-modules/jira/default.nix
index 950c08989aac..d7c1d60f66c1 100644
--- a/pkgs/development/python-modules/jira/default.nix
+++ b/pkgs/development/python-modules/jira/default.nix
@@ -36,12 +36,12 @@ buildPythonPackage rec {
     hash = "sha256-P3dbrBKpHvLNIA+JBeSXEQl4QVZ0FdKkNIU8oPHWw6k=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     defusedxml
     packaging
     requests
