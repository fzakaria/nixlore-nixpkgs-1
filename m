From: "Kairixir" <35051006+Kairixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotube: 3.9.0 -> 4.0.0
Date: Sat, 08 Mar 2025 12:01:58 +0000
Message-ID: <388187.patch.a7caa3c574f9@nixpkgs.nixlore.dev>
In-Reply-To: <388187@nixpkgs.nixlore.dev>
References: <388187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388187/commits/a7caa3c574f953405fbc63cc9d98587941a7c430
X-GitHub-Login: Kairixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 1337e51c7da3..f1803cde2c6e 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spotube";
-  version = "3.9.0";
+  version = "4.0.0";
 
   src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
 
@@ -93,19 +93,19 @@ stdenv.mkDerivation (finalAttrs: {
     {
       "aarch64-linux" = fetchArtifact {
         filename = "Spotube-linux-aarch64.deb";
-        hash = "sha256-KBuUAgUU6c/rBkkbpYjSarzckIoi+gRtCkumvtaoras=";
+        hash = "sha256-q+0ah6C83zVdrWWMmaBvZebRQP0Ie83Ewp7hjnp2NPw=";
       };
       "x86_64-linux" = fetchArtifact {
         filename = "Spotube-linux-x86_64.deb";
-        hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
+        hash = "sha256-pk+xi7y0Qilmzk70T4u747zzFn4urZ6Kwuiqq+/q8uM=";
       };
       "x86_64-darwin" = fetchArtifact {
         filename = "Spotube-macos-universal.dmg";
-        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
+        hash = "sha256-ielRdH+D1QdrKH4OxQFdw6rpzURBs/dRf/synS/Vrdk=";
       };
       "aarch64-darwin" = fetchArtifact {
         filename = "Spotube-macos-universal.dmg";
-        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
+        hash = "sha256-ielRdH+D1QdrKH4OxQFdw6rpzURBs/dRf/synS/Vrdk=";
       };
     };
 
