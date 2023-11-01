From: "Matt Whiteley" <mwhiteley@fastly.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove period from description
Date: Wed, 01 Nov 2023 00:45:20 +0000
Message-ID: <264701.patch.a1a2af3655d4@nixpkgs.nixlore.dev>
In-Reply-To: <264701@nixpkgs.nixlore.dev>
References: <264701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264701/commits/a1a2af3655d4a75e3b8544ae3a546be1d8e24bf5
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simde/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
index f5dc2969d62a..f6f3364f210e 100644
--- a/pkgs/by-name/si/simde/package.nix
+++ b/pkgs/by-name/si/simde/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://simd-everywhere.github.io";
-    description = "Implementations of SIMD instruction sets for systems which don't natively support them.";
+    description = "Implementations of SIMD instruction sets for systems which don't natively support them";
     license = with licenses; [mit];
     platforms = flatten (with platforms; [
       arm
