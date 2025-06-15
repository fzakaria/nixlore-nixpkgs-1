From: "Felix Salcher" <dev.felix.salcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] update description
Date: Sun, 15 Jun 2025 15:42:12 +0000
Message-ID: <417003.patch.cfaa00d614d2@nixpkgs.nixlore.dev>
In-Reply-To: <417003@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003/commits/cfaa00d614d2ed926e53ec9bf68ee93252f8fc52
X-GitHub-Login: salfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessionizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
index 19f53aacc68e..dd1f85c4dfcf 100644
--- a/pkgs/by-name/se/sessionizer/package.nix
+++ b/pkgs/by-name/se/sessionizer/package.nix
@@ -23,7 +23,7 @@ buildGoModule {
   buildInputs = [pkgs.fzf];
 
   meta = with lib; {
-    description = "Session manager for tmux";
+    description = "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
     homepage = "https://github.com/salfel/sessionizer";
     license = licenses.gpl3;
     maintainers = with maintainers; [salfel];
