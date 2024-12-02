From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdis: 0.1.22 -> 0.1.23
Date: Mon, 02 Dec 2024 08:04:21 +0000
Message-ID: <361012.patch.bde0d334df3c@nixpkgs.nixlore.dev>
In-Reply-To: <361012@nixpkgs.nixlore.dev>
References: <361012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361012/commits/bde0d334df3c34fe4a4e398641852befd204882f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webdis/package.nix b/pkgs/by-name/we/webdis/package.nix
index 02cab4c36570..547d33b08230 100644
--- a/pkgs/by-name/we/webdis/package.nix
+++ b/pkgs/by-name/we/webdis/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "webdis";
-  version = "0.1.22";
+  version = "0.1.23";
 
   src = fetchFromGitHub {
     owner = "nicolasff";
     repo = "webdis";
     rev = finalAttrs.version;
-    hash = "sha256-83nZMqRK1uEWR1xn9lzbTyM0kuAkhmvm999cGu6Yu3k=";
+    hash = "sha256-eFUI3RDDrEI1bV+SfTVsIO6yjswK7tzgNsNepoo7DQ4=";
   };
 
   buildInputs = [ hiredis http-parser jansson libevent ];
