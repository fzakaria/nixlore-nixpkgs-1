From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftool: 0.2.5 -> 0.2.8
Date: Sat, 21 Nov 2026 08:05:46 +0000
Message-ID: <591202.patch.0f46a6cc0f30@nixpkgs.nixlore.dev>
In-Reply-To: <591202@nixpkgs.nixlore.dev>
References: <591202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591202/commits/0f46a6cc0f300fc0388f87d2d325f96bf82aaeb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sftool/package.nix b/pkgs/by-name/sf/sftool/package.nix
index 47564f0af7aa..f4660c49e578 100644
--- a/pkgs/by-name/sf/sftool/package.nix
+++ b/pkgs/by-name/sf/sftool/package.nix
@@ -10,15 +10,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sftool";
-  version = "0.2.5";
+  version = "0.2.8";
   src = fetchFromGitHub {
     owner = "OpenSiFli";
     repo = "sftool";
     tag = finalAttrs.version;
-    hash = "sha256-ty95ZIFztbYOzdNfWNiDbPNbY3Jqyz2e2PZphPWE1mA=";
+    hash = "sha256-uwQq68G8H6hKyT3YoP1zwMKP5l3z3Q0L5+SS9XI78lk=";
   };
 
-  cargoHash = "sha256-0V+n6QhKfzQVy6emzNX6178PtYTaHVSWL5tW5BvqEpU=";
+  cargoHash = "sha256-DZ2CsPl/ax2Ak88Va4tZxOnyS++pQs6zHw2uYfWFGdU=";
 
   nativeBuildInputs = [
     pkg-config
