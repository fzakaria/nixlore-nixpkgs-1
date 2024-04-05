From: "mgt" <mgt@oi-wiki.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstyle: 0.11.8 -> 0.11.11
Date: Fri, 05 Apr 2024 17:06:10 +0000
Message-ID: <301887.patch.2c153f23fdf0@nixpkgs.nixlore.dev>
In-Reply-To: <301887@nixpkgs.nixlore.dev>
References: <301887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301887/commits/2c153f23fdf0dca5468148911f42a761858a7e8e
X-GitHub-Login: Enter-tainer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typstyle/Cargo.lock  | 2 +-
 pkgs/by-name/ty/typstyle/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typstyle/Cargo.lock b/pkgs/by-name/ty/typstyle/Cargo.lock
index 508bff37453e..9d8cabdebf58 100644
--- a/pkgs/by-name/ty/typstyle/Cargo.lock
+++ b/pkgs/by-name/ty/typstyle/Cargo.lock
@@ -3649,7 +3649,7 @@ dependencies = [
 
 [[package]]
 name = "typstyle"
-version = "0.11.8"
+version = "0.11.11"
 dependencies = [
  "anyhow",
  "clap",
diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
index 0fbf1d80ee4e..7f4b60fd6364 100644
--- a/pkgs/by-name/ty/typstyle/package.nix
+++ b/pkgs/by-name/ty/typstyle/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "typstyle";
-  version = "0.11.8";
+  version = "0.11.11";
 
   src = fetchFromGitHub {
     owner = "Enter-tainer";
     repo = "typstyle";
     rev = "v${version}";
-    hash = "sha256-N3dGoLGq9UxTgupowPDE6t2xK6csAPEIcI8zZ1y3gvs=";
+    hash = "sha256-Ov+kgKTOSD3KjHV6Rcn65+7wvh3FKRs4mqVFTmJYEp0=";
   };
 
   cargoLock = {
