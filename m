From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 0-unstable-2024-10-28 -> 0-unstable-2024-11-11
Date: Tue, 10 Dec 2024 10:49:15 +0000
Message-ID: <363875.patch.fe8846dad6e2@nixpkgs.nixlore.dev>
In-Reply-To: <363875@nixpkgs.nixlore.dev>
References: <363875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363875/commits/fe8846dad6e2ca0e7aabd2617664049eed188f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index dec0433ff336..22c4883da058 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "0-unstable-2024-10-28";
+  version = "0-unstable-2024-11-11";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
-    rev = "e162c7e9be2521a357fba4bee13af85437a1027b";
+    rev = "34311dabf430d6051d7e97f6081842a5394d2a67";
     fetchSubmodules = true;
-    hash = "sha256-+suq0gV8zRDhF3ApnzQCC/5st59VniU6v7TcDdght6Q=";
+    hash = "sha256-sjgnai7RJemIXuviXhW6+L/zioz7UePaOUh3mVteGww=";
   };
 
   nativeBuildInputs = [ cmake ];
