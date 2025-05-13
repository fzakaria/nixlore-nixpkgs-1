From: "Jennifer Zhou" <jennifer@jezh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add changelog
Date: Tue, 13 May 2025 01:53:13 +0000
Message-ID: <406635.patch.0b3c382ad922@nixpkgs.nixlore.dev>
In-Reply-To: <406635@nixpkgs.nixlore.dev>
References: <406635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406635/commits/0b3c382ad922cac542f574053456babde108425d
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-mono/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
index 48135ab07c9f..a3f323aa6efb 100644
--- a/pkgs/by-name/dm/dm-mono/package.nix
+++ b/pkgs/by-name/dm/dm-mono/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
 }:
-
 stdenvNoCC.mkDerivation {
   pname = "dm-mono";
   version = "1.0-unstable-2020-04-15";
@@ -26,6 +25,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Monospace typeface";
     homepage = "https://github.com/googlefonts/dm-mono";
+    changelog = "https://github.com/googlefonts/dm-mono/blob/main/CHANGELOG.md";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ jennifgcrl ];
   };
