From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] test 3 update librewolf-bin
Date: Fri, 03 Jan 2025 17:03:29 +0000
Message-ID: <370668.patch.b338c60ebc2b@nixpkgs.nixlore.dev>
In-Reply-To: <370668@nixpkgs.nixlore.dev>
References: <370668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370668/commits/b338c60ebc2b4f09e47c3ef2df054ca0cb6e31fd
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index 005bfc6809c9..bda9b0ec21dd 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -24,7 +24,7 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    description = "This is another Test | Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
+    description = "This is another Test 2 | Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ dwrege ];
