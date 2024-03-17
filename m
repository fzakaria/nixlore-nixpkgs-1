From: "Soussi Mohamed Nour" <88513682+ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update package.nix
Date: Sun, 17 Mar 2024 12:45:05 +0000
Message-ID: <296636.patch.331387b74451@nixpkgs.nixlore.dev>
In-Reply-To: <296636@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636/commits/331387b7445146437ce69f9373f74e1f73b671cb
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jussi Kuokkanen <44469719+Lurkki14@users.noreply.github.com>
---
 pkgs/by-name/vi/vidmerger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index 2ec2bd135f4c..004eeeedb4ef 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Merge video & audio files via CLI ";
     homepage = "https://github.com/TGotwig/vidmerger";
-    license = licenses.free;
+    license = licenses.unfree;
     maintainers = with maintainers; [ ByteSudoer ];
     mainProgram = "vidmerger";
   };
