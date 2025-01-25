From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timewall: 1.3.0 -> 1.4.0
Date: Sat, 25 Jan 2025 11:58:02 +0000
Message-ID: <376672.patch.4503105f46a5@nixpkgs.nixlore.dev>
In-Reply-To: <376672@nixpkgs.nixlore.dev>
References: <376672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376672/commits/4503105f46a5a21fafe44a54ac1312b1c41b63d0
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timewall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timewall/package.nix b/pkgs/by-name/ti/timewall/package.nix
index 7f35f4f88f43..23b331d0be5f 100644
--- a/pkgs/by-name/ti/timewall/package.nix
+++ b/pkgs/by-name/ti/timewall/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "timewall";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "timewall";
     rev = version;
-    hash = "sha256-B3pZCjl7Z78vAYYzceicwjmGfTbzYgrhpldUJnY8Aqs=";
+    hash = "sha256-4mlI/1BaxIaHTfPvd1smJ13hc0XNBrjMkDP2SsTleJs=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-M7o2EKBVvx0RzPDwinHUJp20NHqcFwBO6QTRvGMfHa0=";
+  cargoHash = "sha256-CHWwkfUieV71EvPdquG9L3smtthq/2DRtYr/Xj5NpiY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
