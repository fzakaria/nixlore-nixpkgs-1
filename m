From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sink-rotate: 1.0.4 -> 2.2.0
Date: Fri, 12 Jul 2024 05:21:38 +0000
Message-ID: <326469.patch.0aeed624b07a@nixpkgs.nixlore.dev>
In-Reply-To: <326469@nixpkgs.nixlore.dev>
References: <326469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326469/commits/0aeed624b07a0f26c3af312db089231d43d5fe33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sink-rotate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
index 44fd2a7dc12d..e8eb89d38c28 100644
--- a/pkgs/by-name/si/sink-rotate/package.nix
+++ b/pkgs/by-name/si/sink-rotate/package.nix
@@ -6,7 +6,7 @@
 , makeWrapper
 }:
 let
-  version = "1.0.4";
+  version = "2.2.0";
 in
 rustPlatform.buildRustPackage {
   pname = "sink-rotate";
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage {
     owner = "mightyiam";
     repo = "sink-rotate";
     rev = "v${version}";
-    hash = "sha256-q20uUr+7yLJlZc5YgEkY125YrZ2cuJrPv5IgWXaYRlo=";
+    hash = "sha256-ZHbisG9pdctkwfD1S3kxMZhBqPw0Ni5Q9qQG4RssnSw=";
   };
 
-  cargoHash = "sha256-MPeyPTkxpi6iw/BT5m4S7jVBD0c2zG2rsv+UZWQxpUU=";
+  cargoHash = "sha256-TWuyU1+F3zEcFFd8ZeZmL3IvpKLLv3zimZ2WFVYFqyo=";
 
   buildInputs = [ makeWrapper ];
 
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage {
   '';
 
   meta = with lib; {
-    description = "Command that rotates default between two PipeWire audio sinks";
+    description = "Command that rotates the default PipeWire audio sink";
     homepage = "https://github.com/mightyiam/sink-rotate";
     license = licenses.mit;
     maintainers = with maintainers; [ mightyiam ];
