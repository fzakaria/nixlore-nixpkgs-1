From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] spirv-llvm-translator: update version for llvm 14
Date: Sun, 16 Mar 2025 12:37:33 +0000
Message-ID: <390376.patch.ad024fb18a7c@nixpkgs.nixlore.dev>
In-Reply-To: <390376@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376/commits/ad024fb18a7cb7fab1c774c5615e8c560a37b50b
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 47b9544ee475..99b3d2f4f59f 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -48,10 +48,10 @@ let
         hash = "sha256-OsDohXRxovtEXaWiRGp8gJ0dXmoALyO+ZimeSO8aPVI=";
       }
     else if llvmMajor == "14" then
-      {
-        version = "14.0.0+unstable-2024-07-15";
-        rev = "2823e7052b7999c10fff63bc8089e5aa205716f4";
-        hash = "sha256-8/4B74hYge6WiH7PzRGEgE3W7f9IkQ4VMmfkWKYA/l4=";
+      rec {
+        version = "14.0.10";
+        rev = "v${version}";
+        hash = "sha256-OYbopU9iuwuppqmwdO5um7c7m0/fbYn2G4lkHvTxDvY=";
       }
     else if llvmMajor == "11" then
       {
