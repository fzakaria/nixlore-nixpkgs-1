From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-language-server: 1.3.12 -> 1.3.13
Date: Sun, 19 Jan 2025 01:34:43 +0000
Message-ID: <374935.patch.39084790b008@nixpkgs.nixlore.dev>
In-Reply-To: <374935@nixpkgs.nixlore.dev>
References: <374935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374935/commits/39084790b008b38a8ef0b4edb4cf2a2182d38b17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-language-server/package.nix b/pkgs/by-name/ko/kotlin-language-server/package.nix
index b257d2fd1256..e9bd6b1aecbc 100644
--- a/pkgs/by-name/ko/kotlin-language-server/package.nix
+++ b/pkgs/by-name/ko/kotlin-language-server/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin-language-server";
-  version = "1.3.12";
+  version = "1.3.13";
   src = fetchzip {
     url = "https://github.com/fwcd/kotlin-language-server/releases/download/${version}/server.zip";
-    hash = "sha256-poWaU0vZS1cpMbbvN7/s1RRUKhekdfTi08fF/IZsVGs=";
+    hash = "sha256-ypiOeXA+14Js31WPGJAdSjskQJR9sBPVWGecLkKHiN4=";
   };
 
   dontBuild = true;
