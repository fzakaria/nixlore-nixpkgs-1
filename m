From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slstatus: 1.0 -> 1.1
Date: Fri, 02 May 2025 07:13:13 +0000
Message-ID: <403560.patch.cc3fd80059fb@nixpkgs.nixlore.dev>
In-Reply-To: <403560@nixpkgs.nixlore.dev>
References: <403560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403560/commits/cc3fd80059fb323715ff6be59b5c43a13aba7fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slstatus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
index 090c0454def1..503c4292713c 100644
--- a/pkgs/applications/misc/slstatus/default.nix
+++ b/pkgs/applications/misc/slstatus/default.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation rec {
   pname = "slstatus";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchgit {
     url = "https://git.suckless.org/slstatus";
     rev = version;
-    hash = "sha256-cFah6EgApslLSlJaOy/5W9ZV9Z1lzfKye/rRh9Om3T4=";
+    hash = "sha256-MRDovZpQsvnLEvsbJNBzprkzQQ4nIs1T9BLT+tSGta8=";
   };
 
   preBuild =
