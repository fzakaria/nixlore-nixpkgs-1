From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] beets-unstable: 2.2.0-unstable-2025-03-12 -> 2.3.0
Date: Thu, 08 May 2025 07:50:42 +0000
Message-ID: <405156.patch.b2f01568422a@nixpkgs.nixlore.dev>
In-Reply-To: <405156@nixpkgs.nixlore.dev>
References: <405156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405156/commits/b2f01568422aaacd1582923421d43550c79c5211
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 75e57999059f..247c3a4a13eb 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -44,12 +44,12 @@ lib.makeExtensible (
 
     beets-unstable = callPackage ./common.nix {
       inherit python3Packages;
-      version = "2.2.0-unstable-2025-03-12";
+      version = "2.3.0";
       src = fetchFromGitHub {
         owner = "beetbox";
         repo = "beets";
-        rev = "670a3bcd17a46883c71cf07dd313fcd0dff4be9d";
-        hash = "sha256-hSY7FhpPL4poOY1/gqk7oLNgQ7KA/MJqx50xOLIP0QA=";
+        rev = "250b0da900c095a09bedc1a0717381010c01a3c6";
+        hash = "sha256-mH3m2O+q5Ys9DJD3ulmhViyf/VPEpHevjmNerVe327s=";
       };
     };
 
