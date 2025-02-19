From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tangle: 1.3.1 -> 1.4.4
Date: Wed, 19 Feb 2025 23:00:29 +0000
Message-ID: <383498.patch.5210741f471f@nixpkgs.nixlore.dev>
In-Reply-To: <383498@nixpkgs.nixlore.dev>
References: <383498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383498/commits/5210741f471fc7695d1681dce1194146d97b75e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md-tangle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/md-tangle/package.nix b/pkgs/by-name/md/md-tangle/package.nix
index 8228dade2ef1..534a2d41a2e7 100644
--- a/pkgs/by-name/md/md-tangle/package.nix
+++ b/pkgs/by-name/md/md-tangle/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "md-tangle";
-  version = "1.3.1";
+  version = "1.4.4";
 
   # By some strange reason, fetchPypi fails miserably
   src = fetchFromGitHub {
     owner = "joakimmj";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-cUME2AHK/Fva+1TSTE6hNu0SE/V1FOwcSxWF0+iZhS4=";
+    tag = "v${version}";
+    hash = "sha256-PkOKSsyY8uwS4mhl0lB+KGeUvXfEc7PUDHZapHMYv4c=";
   };
 
   # Pure Python application, uses only standard modules and comes without
