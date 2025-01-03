From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] test 5 update librewolf-bin
Date: Fri, 03 Jan 2025 17:09:07 +0000
Message-ID: <370669.patch.f8c73979b2ee@nixpkgs.nixlore.dev>
In-Reply-To: <370669@nixpkgs.nixlore.dev>
References: <370669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370669/commits/f8c73979b2ee40e60a80224d742640530ffa1865
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index a4f098e93719..ec9a813859a2 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -24,7 +24,7 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    description = "This is another Test 3 | Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
+    description = "This is another Test 4 | Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ dwrege ];
