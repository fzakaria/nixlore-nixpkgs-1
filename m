From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: add mainProgram
Date: Thu, 16 May 2024 07:00:23 +0000
Message-ID: <312141.patch.08c8dbe8ba14@nixpkgs.nixlore.dev>
In-Reply-To: <312141@nixpkgs.nixlore.dev>
References: <312141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312141/commits/08c8dbe8ba14c30f4e23c3140f424a97e3bf3f53
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wowup-cf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index 2fcbd3600309..a9243ef3adb5 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -27,6 +27,7 @@ in appimageTools.wrapType1 {
     longDescription = ''
     WowUp is the community centered World of Warcraft addon updater. We attempt to bring the addon community together in an easy to use updater application. We have an ever growing list of supported features.
     '';
+    mainProgram = "wowup-cf";
     homepage = "https://wowup.io/";
     downloadPage = "https://github.com/WowUp/WowUp.CF/releases";
     license = licenses.unfree;
