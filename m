From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwvucontrol: 0.4.2 -> 0.4.3
Date: Sat, 15 Jun 2024 18:46:21 +0000
Message-ID: <320117.patch.b544811f80bc@nixpkgs.nixlore.dev>
In-Reply-To: <320117@nixpkgs.nixlore.dev>
References: <320117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320117/commits/b544811f80bc9332557dde7d58008937b0718cce
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/saivert/pwvucontrol/compare/0.4.2...0.4.3
---
 pkgs/applications/audio/pwvucontrol/Cargo.lock  | 2 +-
 pkgs/applications/audio/pwvucontrol/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/pwvucontrol/Cargo.lock b/pkgs/applications/audio/pwvucontrol/Cargo.lock
index c07b91890643..82df57eb5730 100644
--- a/pkgs/applications/audio/pwvucontrol/Cargo.lock
+++ b/pkgs/applications/audio/pwvucontrol/Cargo.lock
@@ -920,7 +920,7 @@ dependencies = [
 
 [[package]]
 name = "pwvucontrol"
-version = "0.1.0"
+version = "0.4.3"
 dependencies = [
  "anyhow",
  "futures",
diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
index f6733b1e4fdf..39af0c2fbf3c 100644
--- a/pkgs/applications/audio/pwvucontrol/default.nix
+++ b/pkgs/applications/audio/pwvucontrol/default.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pwvucontrol";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "saivert";
     repo = "pwvucontrol";
     rev = version;
-    hash = "sha256-cWNWdCMk9hF8Nzq2UFBEKSx1zS8JlplMG7B5gv7BaZA=";
+    hash = "sha256-Y8/W0gPWWYatZ/voAX7iddEtmZ2/lIpcuBPNaH52WGQ=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
