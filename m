From: "Per Hurtig" <per.hurtig@kau.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: 0.2.0 -> 0.3.0
Date: Tue, 03 Jun 2025 08:49:02 +0000
Message-ID: <413528.patch.64a2e40028b6@nixpkgs.nixlore.dev>
In-Reply-To: <413528@nixpkgs.nixlore.dev>
References: <413528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413528/commits/64a2e40028b6cc807a92db91952b58c9edd2586e
X-GitHub-Login: perhurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 26514d2d1305..d6eb235e03d8 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -10,18 +10,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "tdf";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "itsjunetime";
     repo = "tdf";
     fetchSubmodules = true;
-    rev = "a2b728fae3c5b0addfa64e8d3e44eac6fd50f1d9";
-    hash = "sha256-0as/tKw0nKkZn+5q5PlKwK+LZK0xWXDAdiD3valVjBs=";
+    rev = "e16163efb87e63e692cd2929180ea29def09ba89";
+    hash = "sha256-FezpqyoAtfWoX78APTSWjG9vMJr8FMqy402HuIas3/0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-krIPfi4SM4uCw7NLauudwh1tgAaB8enDWnMC5X16n48=";
+  cargoHash = "sha256-NynxXp6+SM9R9xfbFeLyCvLxiQyRW6LDvlo6QWPBXvs=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
