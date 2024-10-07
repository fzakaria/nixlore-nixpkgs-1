From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2024-10-04 -> 0-unstable-2024-10-06 (1b29816)
Date: Mon, 07 Oct 2024 14:54:32 +0000
Message-ID: <347103.patch.6a8e1c4c796a@nixpkgs.nixlore.dev>
In-Reply-To: <347103@nixpkgs.nixlore.dev>
References: <347103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347103/commits/6a8e1c4c796a36ffeb6cd479e3b48b0873ffb80f
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zhaofengli/attic/compare/61ebdef2e263c091f24807b07701be5cb8068dea..1b29816235b7573fca7f964709fd201e1a187024
---
 pkgs/by-name/at/attic-client/Cargo.lock  | 2 ++
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/Cargo.lock b/pkgs/by-name/at/attic-client/Cargo.lock
index 53a47e002f00..879da15577e9 100644
--- a/pkgs/by-name/at/attic-client/Cargo.lock
+++ b/pkgs/by-name/at/attic-client/Cargo.lock
@@ -325,6 +325,7 @@ dependencies = [
  "maybe-owned",
  "rand",
  "regex",
+ "rsa 0.9.6",
  "ryu",
  "sea-orm",
  "sea-orm-migration",
@@ -355,6 +356,7 @@ dependencies = [
  "jwt-simple",
  "lazy_static",
  "regex",
+ "rsa 0.9.6",
  "serde",
  "serde_with",
  "tracing",
diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 44b6f1b1d886..c45bad9f7102 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -11,13 +11,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "attic";
-  version = "0-unstable-2024-10-04";
+  version = "0-unstable-2024-10-06";
 
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
-    rev = "61ebdef2e263c091f24807b07701be5cb8068dea";
-    hash = "sha256-whgxjoDF7aey3xWy2b9Dp+NHsszK6By+raEbygcSU6w=";
+    rev = "1b29816235b7573fca7f964709fd201e1a187024";
+    hash = "sha256-icNt2T1obK3hFNgBOgiiyOoiScUfz9blmRbNp3aOUBE=";
   };
 
   nativeBuildInputs = [
