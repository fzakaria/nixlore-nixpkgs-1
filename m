From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moz-phab: 1.8.1 -> 1.9.0
Date: Sun, 11 May 2025 04:10:23 +0000
Message-ID: <406057.patch.fa75e35ee962@nixpkgs.nixlore.dev>
In-Reply-To: <406057@nixpkgs.nixlore.dev>
References: <406057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406057/commits/fa75e35ee962a1cdb95cd22e8c74051a78e6c07c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozphab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mozphab/package.nix b/pkgs/by-name/mo/mozphab/package.nix
index 7ab9cff83f7a..ce8fc76cb7dd 100644
--- a/pkgs/by-name/mo/mozphab/package.nix
+++ b/pkgs/by-name/mo/mozphab/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "mozphab";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mozilla-conduit";
     repo = "review";
     tag = version;
-    hash = "sha256-ZiM+4EZjM7WXQfWkHVRTJ/hOHJvf9dRlqzqDHi++xQc=";
+    hash = "sha256-CVpsq9YoEww47uruHYEsJk9YQ39ZFQsMdL0nBc8AHUM=";
   };
 
   build-system = with python3.pkgs; [
