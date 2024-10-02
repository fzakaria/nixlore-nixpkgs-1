From: "matt c" <matt@xhec.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bump screen-pip version and fix remote
Date: Wed, 02 Oct 2024 11:35:37 +0000
Message-ID: <345912.patch.4555d7e8ea05@nixpkgs.nixlore.dev>
In-Reply-To: <345912@nixpkgs.nixlore.dev>
References: <345912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345912/commits/4555d7e8ea054ea56cf17b5f018456a31d41048a
X-GitHub-Login: SomethingGeneric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-pipe/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index 141eca8d82c7..deef369841cd 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -15,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "screen-pipe";
-  version = "0.1.48";
+  version = "0.1.93";
 
   src = fetchFromGitHub {
-    owner = "louis030195";
+    owner = "mediar-ai";
     repo = "screen-pipe";
     rev = "v${version}";
-    hash = "sha256-rWKRCqWFuPO84C52mMrrS4euD6XdJU8kqZsAz28+vWE=";
+    hash = "sha256-70cb41a6229a45fb150884baf9768febe41a629f3e40fb75a931150fd7341b1a=";
   };
 
   cargoLock = {
@@ -80,7 +80,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Personalized AI powered by what you've seen, said, or heard";
-    homepage = "https://github.com/louis030195/screen-pipe";
+    homepage = "https://github.com/mediar-ai/screen-pipe";
     license = licenses.mit;
     maintainers = with maintainers; [ dit7ya ];
     mainProgram = "screen-pipe";
