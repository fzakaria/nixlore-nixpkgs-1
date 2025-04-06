From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwin2rack: 2.13.0 -> 2.13.0-unstable-2025-04-07
Date: Sun, 06 Apr 2025 17:00:23 +0000
Message-ID: <396598.patch.9b844c04dc78@nixpkgs.nixlore.dev>
In-Reply-To: <396598@nixpkgs.nixlore.dev>
References: <396598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396598/commits/9b844c04dc7842dc6e8269aac7d2f121f0dca607
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index e36aed4a6046..f622c15f192e 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -53,7 +53,7 @@ let
 
   vcvRackSdk = srcOnly vcv-rack;
   pname = "airwin2rack";
-  version = "2.13.0";
+  version = "2.13.0-unstable-2025-04-07";
 in
 stdenv.mkDerivation {
   inherit pname;
@@ -62,8 +62,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "baconpaul";
     repo = "airwin2rack";
-    tag = "DAWPlugin";
-    hash = "sha256-xjE9M5fMeOOYncq7xe+v++XvfUL6QZc2tF0jnYWSwKQ=";
+    rev = "595eb7c7ccec5f9e662f8d620579a91dab60c1ff";
+    hash = "sha256-gBphJ6WSPw6DOQk64w8GmLrtuYSF7NFEf6xK1oxOF3w=";
     fetchSubmodules = true;
   };
 
