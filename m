From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synadm: 0.47 -> 0.48
Date: Thu, 08 May 2025 12:03:59 +0000
Message-ID: <405211.patch.3459c8a2b4e0@nixpkgs.nixlore.dev>
In-Reply-To: <405211@nixpkgs.nixlore.dev>
References: <405211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405211/commits/3459c8a2b4e006a4e91c4e0ffaaf1aca3ebf7cff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synadm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/synadm/package.nix b/pkgs/by-name/sy/synadm/package.nix
index da29e374d217..3bfacaa986d1 100644
--- a/pkgs/by-name/sy/synadm/package.nix
+++ b/pkgs/by-name/sy/synadm/package.nix
@@ -7,12 +7,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "synadm";
-  version = "0.47";
+  version = "0.48";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ts/WPonVa+DUvKKa/XbmDDWx3vW17z0orVaIREJfnO0=";
+    hash = "sha256-nXAhXw76yabItI0wnJL8qcsUDpSoG7rWt2Q3xJlqI98=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
