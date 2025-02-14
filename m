From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fum: 0.9.17 -> 1.0.1
Date: Fri, 14 Feb 2025 21:50:53 +0000
Message-ID: <382146.patch.e12ecaeeb475@nixpkgs.nixlore.dev>
In-Reply-To: <382146@nixpkgs.nixlore.dev>
References: <382146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382146/commits/e12ecaeeb475db2cab4ebb1eee71440bf1de9d27
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
index 5cc46efe20fc..49b6d9a18d05 100644
--- a/pkgs/by-name/fu/fum/package.nix
+++ b/pkgs/by-name/fu/fum/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "fum";
-  version = "0.9.17";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "qxb3";
     repo = "fum";
     tag = "v${version}";
-    hash = "sha256-E9Z8bs5bdNcXHRJIkzcISIz8R1wnZu8sO6tXQp+5bpQ=";
+    hash = "sha256-0359ThCHM14uSQFNoKWm88Bk3aOxyhkulSvoXcpNJMc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-yrDukkbbXqS2iAdtY4WZS6VkqSbyeBXWkn2Od4+mWLw=";
+  cargoHash = "sha256-XyMf9v9Pfl+j2E1BnNl8SkDvu/0LZ6av9/dsDc0zA8U=";
 
   nativeBuildInputs = [
     autoPatchelfHook
