From: "Aaron Honeycutt" <aaron@system76.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Resync with upstream
Date: Fri, 12 Jan 2024 17:54:06 +0000
Message-ID: <280548.patch.9ffbcb25ebaa@nixpkgs.nixlore.dev>
In-Reply-To: <280548@nixpkgs.nixlore.dev>
References: <280548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280548/commits/9ffbcb25ebaa8714e74bf4cd5ef6d174e7c391d4
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/Cargo.lock  | 1 +
 pkgs/by-name/co/cosmic-term/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-term/Cargo.lock b/pkgs/by-name/co/cosmic-term/Cargo.lock
index a4e7dfc3bab0..1cb8dc120447 100644
--- a/pkgs/by-name/co/cosmic-term/Cargo.lock
+++ b/pkgs/by-name/co/cosmic-term/Cargo.lock
@@ -871,6 +871,7 @@ dependencies = [
  "fork",
  "i18n-embed",
  "i18n-embed-fl",
+ "indexmap",
  "lazy_static",
  "libcosmic",
  "log",
diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 251ac4903c4d..91f0be9cf80b 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -24,8 +24,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
-    rev = "c5c78b04f0eef9bbeb600272b9fba3db6e0afcc8";
-    hash = "sha256-9TesJrOXCFnc9oJqp9MQN+7MZpV/0pbT0+PeNSAPcdQ=";
+    rev = "4e0e84a4b11cab5c9bd965e6abd6bca55269db1d";
+    hash = "sha256-LqMMgj2Pv80oln2vNRidShyGyxWFeFB01aYqUXsIln0=";
   };
 
   cargoLock = {
