From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] srgn: fix metadata
Date: Sun, 03 Mar 2024 19:54:44 +0000
Message-ID: <293076.patch.4c8c30b01663@nixpkgs.nixlore.dev>
In-Reply-To: <293076@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076/commits/4c8c30b0166363efc5ba2a7cbf673c508c83d090
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srgn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
index 781b132d8cde..0cff1e0b41a8 100644
--- a/pkgs/by-name/sr/srgn/package.nix
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "A code surgeon for precise text and code transplantation.";
-    homepage = "https://github.com/NixOS/nixpkgs/issues/293066";
+    homepage = "https://github.com/alexpovel/srgn";
     license = licenses.mit;
     maintainers = with maintainers; [ binarycat ];
     mainProgram = "srgn";
