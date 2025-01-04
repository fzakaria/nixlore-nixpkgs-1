From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volumeicon: update homepage
Date: Sat, 04 Jan 2025 16:50:42 +0000
Message-ID: <370899.patch.1f3d0b2d4713@nixpkgs.nixlore.dev>
In-Reply-To: <370899@nixpkgs.nixlore.dev>
References: <370899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370899/commits/1f3d0b2d471358a782b8fe5779d0e37e4f4e0903
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volumeicon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/volumeicon/package.nix b/pkgs/by-name/vo/volumeicon/package.nix
index 78df43f50add..c8925b4ce9a4 100644
--- a/pkgs/by-name/vo/volumeicon/package.nix
+++ b/pkgs/by-name/vo/volumeicon/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Lightweight volume control that sits in your systray";
-    homepage = "http://nullwise.com/volumeicon.html";
+    homepage = "https://nullwise.com/pages/volumeicon/volumeicon.html";
     platforms = platforms.linux;
     maintainers = with maintainers; [ bobvanderlinden ];
     license = licenses.gpl3;
