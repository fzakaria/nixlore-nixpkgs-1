From: "Craft" <djcraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pmbootstrap: 2.2.0 -> 2.3.1
Date: Sun, 19 May 2024 19:23:28 +0000
Message-ID: <312969.patch.6f8618fe8745@nixpkgs.nixlore.dev>
In-Reply-To: <312969@nixpkgs.nixlore.dev>
References: <312969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312969/commits/6f8618fe8745705cee0747e4c01801074d7b9e31
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pmbootstrap from 2.2.0 to 2.3.1.
---
 pkgs/tools/misc/pmbootstrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
index 03cc7997e225..f92e10cbb065 100644
--- a/pkgs/tools/misc/pmbootstrap/default.nix
+++ b/pkgs/tools/misc/pmbootstrap/default.nix
@@ -3,13 +3,13 @@
 
 buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "postmarketos";
     repo = pname;
     rev = version;
-    hash = "sha256-wRJvvABIUPh79QfS8VcwRueB/vO9oGcqyE/OugfTsd8=";
+    hash = "sha256-0hC84Gyfr1FOpZGAc7pAhz/QBSTA5A/Lu/ZJdzlEcX4=";
   };
 
   pmb_test = "${src}/test";
