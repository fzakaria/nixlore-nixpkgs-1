From: "Dominic Wrege" <dominic.wrege001@stud.fh-dortmund.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-bin: update description
Date: Sat, 28 Dec 2024 20:17:24 +0000
Message-ID: <368917.patch.7f6a4eb66fcf@nixpkgs.nixlore.dev>
In-Reply-To: <368917@nixpkgs.nixlore.dev>
References: <368917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368917/commits/7f6a4eb66fcf9b0ff7becb0ce1a22431013aa6cf
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index d6b0960df7c6..de8759d42749 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -24,7 +24,7 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
+    description = "This is a test | Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ ];
