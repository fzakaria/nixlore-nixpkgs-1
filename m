From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fb303: 2025.09.15.00 -> 2025.10.06.00
Date: Fri, 28 Feb 2025 04:43:21 +0000
Message-ID: <385727.patch.33b06b1d3047@nixpkgs.nixlore.dev>
In-Reply-To: <385727@nixpkgs.nixlore.dev>
References: <385727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385727/commits/33b06b1d3047cb33111b5da045aa8e96fce0e2e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fb303/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 6c5017bde61b..a602ed951a71 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fb303";
-  version = "2025.09.15.00";
+  version = "2025.10.06.00";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fb303";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6suO1SE8+WASQiHLtiieu3nrjEYqSPnKxw7nHkQ4br0=";
+    hash = "sha256-umCs/rLM+Rj5fRvPb81iTRO2A9FCHGOTyNl2k0BasJw=";
   };
 
   patches = [
