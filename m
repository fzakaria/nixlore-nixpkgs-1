From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: add meta.mainProgram
Date: Wed, 18 Sep 2024 16:22:48 +0000
Message-ID: <342834.patch.2f2acb7895d7@nixpkgs.nixlore.dev>
In-Reply-To: <342834@nixpkgs.nixlore.dev>
References: <342834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342834/commits/2f2acb7895d782ef5f8f73f67a0fedcbf267a2f6
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotenberg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index c68a6255fd25..e783eb806944 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -88,6 +88,7 @@ buildGoModule rec {
 
   meta = {
     description = "Converts numerous document formats into PDF files";
+    mainProgram = "gotenberg";
     homepage = "https://gotenberg.dev";
     changelog = "https://github.com/gotenberg/gotenberg/releases/tag/v${version}";
     license = lib.licenses.mit;
