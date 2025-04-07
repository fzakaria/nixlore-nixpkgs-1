From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence2: 2.22.1 -> 2.22.2
Date: Mon, 07 Apr 2025 07:55:35 +0000
Message-ID: <396757.patch.d0e39e66ae7b@nixpkgs.nixlore.dev>
In-Reply-To: <396757@nixpkgs.nixlore.dev>
References: <396757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396757/commits/d0e39e66ae7b38502b95ab4b6f1d66112d00f087
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepresence2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index e5aea69a6f1a..54c3e912ba69 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -31,13 +31,13 @@ let
 in
 buildGoModule rec {
   pname = "telepresence2";
-  version = "2.22.1";
+  version = "2.22.2";
 
   src = fetchFromGitHub {
     owner = "telepresenceio";
     repo = "telepresence";
     rev = "v${version}";
-    hash = "sha256-Bae77Kzc2cWxIb1yYKXctffuiC3ICPfi0qYP6fgaqvQ=";
+    hash = "sha256-Tvlh8F/L1vrPKMNCIBaiDSr8Kgyd/1Y2XJt9PGCeiFY=";
   };
 
   propagatedBuildInputs = [
@@ -51,7 +51,7 @@ buildGoModule rec {
     export CGO_ENABLED=0
   '';
 
-  vendorHash = "sha256-toqQDa3hY2EvWjYpFXWafV9yj1U5CZXZOqQAQtOMITo=";
+  vendorHash = "sha256-hxCL1Se6SaOdRx7MZzGIqaje81s/fQensl0X6B7ZdT4=";
 
   ldflags = [
     "-s"
