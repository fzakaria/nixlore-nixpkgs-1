From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addwater: 1.2.2 -> 1.2.5
Date: Mon, 03 Feb 2025 15:29:17 +0000
Message-ID: <379115.patch.dc89413b009b@nixpkgs.nixlore.dev>
In-Reply-To: <379115@nixpkgs.nixlore.dev>
References: <379115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379115/commits/dc89413b009b732d578e91f4d6a682050edb087e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest patchlevel of addwater.

Link to github comparison from 1.2.2 -> 1.2.5 :
https://github.com/largestgithubuseronearth/addwater/compare/v1.2.2...v1.2.5
---
 pkgs/by-name/ad/addwater/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/addwater/package.nix b/pkgs/by-name/ad/addwater/package.nix
index d79cf096aebb..1e835df03eee 100644
--- a/pkgs/by-name/ad/addwater/package.nix
+++ b/pkgs/by-name/ad/addwater/package.nix
@@ -15,7 +15,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "addwater";
-  version = "1.2.2";
+  version = "1.2.5";
   # built with meson, not a python format
   pyproject = false;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     owner = "largestgithubuseronearth";
     repo = "addwater";
     tag = "v${version}";
-    hash = "sha256-BpV4nJbJNMI0Nzzsl1NbsWTNRMFRBSrUF1+Qdd7h6eg=";
+    hash = "sha256-Klz7FYlvkiokoISXsVvyWGKWR/MVhpj4OjQQhvPzju4=";
   };
 
   buildInputs = [
