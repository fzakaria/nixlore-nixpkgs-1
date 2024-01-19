From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle-dl: 2.2.2.4 -> 2.3.2.5
Date: Fri, 19 Jan 2024 03:13:28 +0000
Message-ID: <281941.patch.b19b7edf65a1@nixpkgs.nixlore.dev>
In-Reply-To: <281941@nixpkgs.nixlore.dev>
References: <281941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281941/commits/b19b7edf65a14ae6c3bf7192d620e27b0d80eb51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/moodle-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/moodle-dl/default.nix b/pkgs/tools/networking/moodle-dl/default.nix
index 76c3e4b1a20a..f8c67e15e68d 100644
--- a/pkgs/tools/networking/moodle-dl/default.nix
+++ b/pkgs/tools/networking/moodle-dl/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "moodle-dl";
-  version = "2.2.2.4";
+  version = "2.3.2.5";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-76JU/uYJH7nVWCR+d8vvjYCCSMfe/8R9l756AmzZPHU=";
+    hash = "sha256-O+NRQwiYwYLlsscoEMyl9W4IHF0Ad7Hn9PWGgby7r0A=";
   };
 
   propagatedBuildInputs = with python3Packages; [
