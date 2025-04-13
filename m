From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] steamtinkerlaunch: 12.12-unstable-2024-05-03 -> 12.12-unstable-2025-02-21
Date: Sun, 13 Apr 2025 00:33:31 +0000
Message-ID: <398244.patch.f1846cee8ed8@nixpkgs.nixlore.dev>
In-Reply-To: <398244@nixpkgs.nixlore.dev>
References: <398244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398244/commits/f1846cee8ed85225a5a3fab9b6fb4a2d55457e95
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index 7f3fdbc3b933..858a9487fac5 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -20,13 +20,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "steamtinkerlaunch";
-  version = "12.12-unstable-2024-05-03";
+  version = "12.12-unstable-2025-02-21";
 
   src = fetchFromGitHub {
     owner = "sonic2kk";
     repo = "steamtinkerlaunch";
-    rev = "59b421b2f3686120a076909a4a158824cd4ef05e";
-    hash = "sha256-CGtSGAm+52t2zFsPJEsm76w+FEHhbOd9NYuerGa31tc=";
+    rev = "36e917c383a333caa43e187c06c0aed0c30c0421";
+    hash = "sha256-I7Aa7bZ6WB5LfCxyZUbl7fshyr2YWlZTMZDJKCODvhY=";
   };
 
   passthru.updateScript = unstableGitUpdater {
