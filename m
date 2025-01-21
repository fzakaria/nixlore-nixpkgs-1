From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kas: 4.6 -> 4.7
Date: Tue, 21 Jan 2025 21:03:19 +0000
Message-ID: <375636.patch.0ae833b2e4ae@nixpkgs.nixlore.dev>
In-Reply-To: <375636@nixpkgs.nixlore.dev>
References: <375636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375636/commits/0ae833b2e4ae453709ba60e9760449e10314fcca
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kas/package.nix b/pkgs/by-name/ka/kas/package.nix
index dd1eedf31c5a..e5d9217e636f 100644
--- a/pkgs/by-name/ka/kas/package.nix
+++ b/pkgs/by-name/ka/kas/package.nix
@@ -8,13 +8,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "kas";
-  version = "4.6";
+  version = "4.7";
 
   src = fetchFromGitHub {
     owner = "siemens";
     repo = pname;
     tag = version;
-    hash = "sha256-WSK9H3X6t4lgNk+PDGQgzYlheeclz9BjEQcHg7ktDZI=";
+    hash = "sha256-P2I3lLa8kuCORdlrwcswrWFwOA8lW2WL4Apv/2T7+f8=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
