From: "Jayden Andrews" <48751572+GreyStinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix-single-space-whitespace
Date: Thu, 14 Nov 2024 01:58:22 +0000
Message-ID: <355795.patch.1f690545a151@nixpkgs.nixlore.dev>
In-Reply-To: <355795@nixpkgs.nixlore.dev>
References: <355795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355795/commits/1f690545a1513ceb35ed07f5e4de0fdc6e63a580
X-GitHub-Login: GreyStinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 3476f6fc9420..bce45dcd1486 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   meta = with lib; {
-    description = " WhatsApp desktop application written in Pyqt6 + PyQt6-WebEngine.";
+    description = "WhatsApp desktop application written in Pyqt6 + PyQt6-WebEngine.";
     homepage = "https://rtosta.com/zapzap-web/";
     mainProgram = "zapzap";
     license = licenses.gpl3Only;
