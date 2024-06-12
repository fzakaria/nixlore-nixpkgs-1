From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] cutemarked-ng: lowercase pname
Date: Wed, 12 Jun 2024 04:43:22 +0000
Message-ID: <319219.patch.a0d7d1506cbd@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/a0d7d1506cbdb9f479754724fb8bb6d52332382f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/cutemarked-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/cutemarked-ng/default.nix b/pkgs/applications/office/cutemarked-ng/default.nix
index cd564199b016..bb1c143979c0 100644
--- a/pkgs/applications/office/cutemarked-ng/default.nix
+++ b/pkgs/applications/office/cutemarked-ng/default.nix
@@ -13,12 +13,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "CuteMarkEd-NG";
+  pname = "cutemarked-ng";
   version = "unstable-2021-07-29";
 
   src = fetchFromGitHub {
     owner = "Waqar144";
-    repo = pname;
+    repo = "CuteMarkEd-NG";
     rev = "9431ac603cef23d6f29e51e18f1eeee156f5bfb3";
     sha256 = "sha256-w/D4C2ZYgI/7ZCDamTQlhrJ9vtvAMThgM/fopkdKWYc";
   };
