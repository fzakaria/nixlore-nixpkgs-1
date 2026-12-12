From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stakk: 3.0.10 -> 3.0.12
Date: Sat, 12 Dec 2026 09:36:23 +0000
Message-ID: <601216.patch.0d306500c419@nixpkgs.nixlore.dev>
In-Reply-To: <601216@nixpkgs.nixlore.dev>
References: <601216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601216/commits/0d306500c4190a9efdaa42da2c56afa5e2e6295a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stakk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
index 4161fe83c6f0..a75b3f7e8c74 100644
--- a/pkgs/by-name/st/stakk/package.nix
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stakk";
-  version = "3.0.10";
+  version = "3.0.12";
 
   src = fetchFromGitHub {
     owner = "glennib";
     repo = "stakk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gsD0Ggl/C9WTt/dyBBlqSt6LqsaAAEmKBGwICcBn7p8=";
+    hash = "sha256-Msd26CH0HH1UD1OYGmEGRd3eYcAaLIybaUz9VYZQ8Mw=";
   };
 
-  cargoHash = "sha256-BEQb54EZDa7hj4opoFLauxGTwUIbxazhCYqtdBjfj8s=";
+  cargoHash = "sha256-5WUrzkE2EaFGHgSwxU0v0F2uCiV3zY4HY21LPedUKEQ=";
 
   useNextest = true;
   # The forgejo transport tests build a reqwest client, which needs a CA bundle.
