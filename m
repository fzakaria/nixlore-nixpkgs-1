From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2024-10-04 -> 0-unstable-2024-10-06
Date: Sun, 06 Oct 2024 00:42:17 +0000
Message-ID: <346759.patch.fc904bd03134@nixpkgs.nixlore.dev>
In-Reply-To: <346759@nixpkgs.nixlore.dev>
References: <346759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346759/commits/fc904bd03134e098bd2fec7cc61e6ac148aad392
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 44b6f1b1d886..079a5b40af7b 100644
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
+    rev = "b4338a16706178caa8832f0c2937e6cffb0a809a";
+    hash = "sha256-HAWAgUCP8VZrxAXNClE1ghkNMCk3FUzDrqEbpi2Or5k=";
   };
 
   nativeBuildInputs = [
