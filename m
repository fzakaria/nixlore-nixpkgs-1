From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orbiton: update meta.homepage
Date: Sun, 19 Jan 2025 01:07:46 +0000
Message-ID: <374931.patch.ffec32e456b2@nixpkgs.nixlore.dev>
In-Reply-To: <374931@nixpkgs.nixlore.dev>
References: <374931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374931/commits/ffec32e456b2d20068cb3141e2e76870781f8db2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbiton/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orbiton/package.nix b/pkgs/by-name/or/orbiton/package.nix
index bd6b29b23808..936c090d6b4c 100644
--- a/pkgs/by-name/or/orbiton/package.nix
+++ b/pkgs/by-name/or/orbiton/package.nix
@@ -50,7 +50,7 @@ buildGoModule rec {
 
   meta = {
     description = "Config-free text editor and IDE limited to VT100";
-    homepage = "https://orbiton.zip";
+    homepage = "https://roboticoverlords.org/orbiton/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "o";
