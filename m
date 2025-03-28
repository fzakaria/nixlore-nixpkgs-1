From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: passthru patchedName
Date: Fri, 28 Mar 2025 17:56:09 +0000
Message-ID: <394065.patch.341c6a59e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <394065@nixpkgs.nixlore.dev>
References: <394065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394065/commits/341c6a59e4c364a156a48cec0dd06463a56228a9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerd-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
index b1620a44c173..38536b31f757 100644
--- a/pkgs/data/fonts/nerd-fonts/default.nix
+++ b/pkgs/data/fonts/nerd-fonts/default.nix
@@ -66,7 +66,7 @@ let
         '';
 
       passthru = {
-        inherit releaseVersion;
+        inherit patchedName releaseVersion;
         updateScript = {
           command = ./update.py;
           supportedFeatures = [ "commit" ];
