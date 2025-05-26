From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2025-05-14 -> 0.13.0-unstable-2025-05-22
Date: Mon, 26 May 2025 04:31:51 +0000
Message-ID: <411004.patch.30ad27df6041@nixpkgs.nixlore.dev>
In-Reply-To: <411004@nixpkgs.nixlore.dev>
References: <411004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411004/commits/30ad27df60415edcce651f373a327f7fea0fbdc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 7f6d40483cc2..82d51341c9fa 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2025-05-14";
+  version = "0.13.0-unstable-2025-05-22";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "82f540bb731fe4ae4575d48aefb2f837491ba4e6";
-    sha256 = "sha256-eP6QQu1FHq08lkZIwaPamuIQg54bLBMDF0UBfQnKiRQ=";
+    rev = "b1011e3fb14df7470d9b74e59042383012b199c6";
+    sha256 = "sha256-gDOGGTS0UPe0ni+zcRUz9CRhkL6hq1PXCzYC9RpqNU8=";
   };
 
   sourceRoot = "${src.name}/klippy";
