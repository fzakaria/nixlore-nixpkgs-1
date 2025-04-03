From: "Franco Cortesi" <cortesifranco3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inv-sig-helper: 0-unstable-2025-03-27 -> 0-unstable-2025-04-03
Date: Thu, 03 Apr 2025 23:00:24 +0000
Message-ID: <395880.patch.8e41292f6f48@nixpkgs.nixlore.dev>
In-Reply-To: <395880@nixpkgs.nixlore.dev>
References: <395880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395880/commits/8e41292f6f48ca4e9ea372ed30223ddb5f2430ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd8ab2609459e1d73da395f6f47da66da9c68405)
---
 pkgs/by-name/in/inv-sig-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 32c722b7153d..1cecccd3ce49 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "inv-sig-helper";
-  version = "0-unstable-2025-03-27";
+  version = "0-unstable-2025-04-03";
 
   src = fetchFromGitHub {
     owner = "iv-org";
     repo = "inv_sig_helper";
-    rev = "1c70bf6375d9f31a459d8d1e409dd3fb5d5f175c";
-    hash = "sha256-MGU7MXFZkJjM0OGiqxs2RQGbPaiRB23w78iZKSo/4hk=";
+    rev = "9073c15822c33ffefa27b55ef2d05fbddfc03273";
+    hash = "sha256-HVaux1QzN625f9rS2J1i3es/ZMjvVqKTY6MvBdcgg/o=";
   };
 
   useFetchCargoVendor = true;
