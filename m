From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polarity: latest-unstable-2025-02-13 -> latest-unstable-2025-02-28
Date: Mon, 03 Mar 2025 07:54:52 +0000
Message-ID: <386627.patch.5dee9a0f9b2c@nixpkgs.nixlore.dev>
In-Reply-To: <386627@nixpkgs.nixlore.dev>
References: <386627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386627/commits/5dee9a0f9b2c9480d6cb4757dac9804b0e788377
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polarity/Cargo.lock  | 3 +++
 pkgs/by-name/po/polarity/package.nix | 6 +++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polarity/Cargo.lock b/pkgs/by-name/po/polarity/Cargo.lock
index 7b8ef2bab1a9..d0468d6b7f2b 100644
--- a/pkgs/by-name/po/polarity/Cargo.lock
+++ b/pkgs/by-name/po/polarity/Cargo.lock
@@ -950,7 +950,9 @@ dependencies = [
  "comrak",
  "driver",
  "opener",
+ "pretty",
  "printer",
+ "url",
 ]
 
 [[package]]
@@ -2634,6 +2636,7 @@ version = "0.1.0"
 dependencies = [
  "askama_escape",
  "pretty",
+ "url",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index cf37b720de30..97d3948130d6 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "polarity";
-  version = "latest-unstable-2025-02-13";
+  version = "latest-unstable-2025-02-28";
 
   src = fetchFromGitHub {
     owner = "polarity-lang";
     repo = "polarity";
-    rev = "48d38742310d320fcf02e585db711ac4f80af742";
-    hash = "sha256-GFMgathIgEG7/4Vo+JWczvUpK7RBzyrnPKj12OW80Mc=";
+    rev = "627a0d0ebfca2a586279e284921e05313514d374";
+    hash = "sha256-Q/lx4/cFpttbGRvyPnMC6YBHn/7kyKZAP5Y2mtBeGQ8=";
   };
 
   cargoLock = {
