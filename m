From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fum: 0.6.4 -> 0.9.10
Date: Fri, 07 Feb 2025 05:45:55 +0000
Message-ID: <379999.patch.0ff50e3b9e3e@nixpkgs.nixlore.dev>
In-Reply-To: <379999@nixpkgs.nixlore.dev>
References: <379999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379999/commits/0ff50e3b9e3eaab1c0c42eec8857d27b810fb303
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
index 96d24f662394..ed6ec7e4f62b 100644
--- a/pkgs/by-name/fu/fum/package.nix
+++ b/pkgs/by-name/fu/fum/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "fum";
-  version = "0.6.4";
+  version = "0.9.10";
 
   src = fetchFromGitHub {
     owner = "qxb3";
     repo = "fum";
     tag = "v${version}";
-    hash = "sha256-vBn76s2ewLVVYhyXviQUmq+AzH6FSVdJaTEJQ2EPlM0=";
+    hash = "sha256-J6XF7/HOPc4nBTomSNT2oG1l8/jAXdrgpvV9b7XaAXc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-7h/KIAIxldXPXUo0lzuBqs6Uf5S5p39yV+kTfLe/LBo=";
+  cargoHash = "sha256-hgMH8THPJv8RhNkMeQzMcKJG2BJ7KccYwdbyWeJlEJc=";
 
   nativeBuildInputs = [
     autoPatchelfHook
