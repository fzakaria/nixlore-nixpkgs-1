From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xmlformat: add maintainer gepbird
Date: Sun, 05 Jan 2025 21:36:26 +0000
Message-ID: <371266.patch.d0196280155f@nixpkgs.nixlore.dev>
In-Reply-To: <371266@nixpkgs.nixlore.dev>
References: <371266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371266/commits/d0196280155f09daa7ca44814663c02d9ef0adf0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index 817e3654385c..57f9f357234a 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Configurable formatter (or 'pretty-printer') for XML documents";
     mainProgram = "xmlformat";
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
     homepage = "https://github.com/someth2say/xmlformat";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
