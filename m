From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k9s: 0.40.10 -> 0.40.11
Date: Tue, 08 Apr 2025 22:47:24 +0000
Message-ID: <397232.patch.b65714c013f7@nixpkgs.nixlore.dev>
In-Reply-To: <397232@nixpkgs.nixlore.dev>
References: <397232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397232/commits/b65714c013f7268979a47cc92752cc9e66e14f99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k9/k9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 20677c9c43be..7fac460457ec 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "k9s";
-  version = "0.40.10";
+  version = "0.40.11";
 
   src = fetchFromGitHub {
     owner = "derailed";
     repo = "k9s";
     rev = "v${version}";
-    hash = "sha256-QGymGiTHT3Qnf9l/hhE3lgJ7TBBjKMe2k1aJ32khU0E=";
+    hash = "sha256-OU8j3p9L/5zesHimPKpS68AJkZanJ+RWy+pljP2EQeo=";
   };
 
   ldflags = [
@@ -32,7 +32,7 @@ buildGoModule rec {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-jAxrOdQcMIH7uECKGuuiTZlyV4aJ/a76IuKGouWg/r4=";
+  vendorHash = "sha256-mIEnRKhNE+bFccecQGbfBbNEfFvzJZ8oUooMCxXuPAw=";
 
   # TODO investigate why some config tests are failing
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
