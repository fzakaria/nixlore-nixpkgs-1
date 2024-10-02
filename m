From: "Nikita Skakun" <nikita@skakun.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: update homepage link
Date: Wed, 02 Oct 2024 21:32:09 +0000
Message-ID: <346012.patch.1c39d26d98c9@nixpkgs.nixlore.dev>
In-Reply-To: <346012@nixpkgs.nixlore.dev>
References: <346012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346012/commits/1c39d26d98c95106151b4e0a43a0ff14b0ae77e6
X-GitHub-Login: nikita-skakun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/ladybird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 60157ca26282..c205806f8740 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Browser using the SerenityOS LibWeb engine with a Qt or Cocoa GUI";
-    homepage = "https://ladybird.dev";
+    homepage = "https://ladybird.org";
     license = licenses.bsd2;
     maintainers = with maintainers; [ fgaz ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
