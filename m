From: "Jennings Zhang" <dev@sl.jennin.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] inv-sig-helper: 0-unstable-2025-04-03 -> 0-unstable-2025-04-23
Date: Mon, 28 Apr 2025 17:25:23 +0000
Message-ID: <402581.patch.a1274f7e3248@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/a1274f7e3248c43cff19fff83b4b58dc641163f1
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9f717f6e153e6f35213cf67c452937e1ae08901)
---
 pkgs/by-name/in/inv-sig-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 1cecccd3ce49..69757859c6cb 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "inv-sig-helper";
-  version = "0-unstable-2025-04-03";
+  version = "0-unstable-2025-04-23";
 
   src = fetchFromGitHub {
     owner = "iv-org";
     repo = "inv_sig_helper";
-    rev = "9073c15822c33ffefa27b55ef2d05fbddfc03273";
-    hash = "sha256-HVaux1QzN625f9rS2J1i3es/ZMjvVqKTY6MvBdcgg/o=";
+    rev = "5d3c7a4574fafe0bc5fbed9e7e33483889832fd4";
+    hash = "sha256-WGh62tjKGe9OD19aq+lP9GfYs5PrGqkeT6VvmtNottQ=";
   };
 
   useFetchCargoVendor = true;
