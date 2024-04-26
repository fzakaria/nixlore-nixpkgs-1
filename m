From: "Jens Binkert" <ce2ca564-cdcd-41b1-b015-6d19edf15a71@8shield.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kb: 0.1.7 -> unstable-20231017
Date: Fri, 26 Apr 2024 06:42:35 +0000
Message-ID: <306917.patch.5699815edc66@nixpkgs.nixlore.dev>
In-Reply-To: <306917@nixpkgs.nixlore.dev>
References: <306917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306917/commits/5699815edc6672c8607ae258fb9b42e32112b64e
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kb/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
index 85a72adebcdd..781368390db5 100644
--- a/pkgs/tools/misc/kb/default.nix
+++ b/pkgs/tools/misc/kb/default.nix
@@ -5,14 +5,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "kb";
-  version = "0.1.7";
+  version = "0.1.7-unstable-2023-10-17";
+  rev = "862a1abc68da7af5128dfb346a2c0f22e2cc9c1d";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "gnebbia";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-K8EAqZbl2e0h03fFwaKIclZTZARDQp1tRo44znxwW0I=";
+    repo = "kb";
+    inherit rev;
+    hash = "sha256-d2NO3E4hX921E/oD93c1w9mROSU2eoGzcO+fO2R5rKo=";
   };
 
   postPatch = ''
