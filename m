From: "Finn Landweber" <finn@landweber.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myrescue: add myrescue-bitmap2ppm, myrescue-stat
Date: Fri, 28 Jun 2024 16:40:09 +0000
Message-ID: <323193.patch.94644ca8aacb@nixpkgs.nixlore.dev>
In-Reply-To: <323193@nixpkgs.nixlore.dev>
References: <323193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323193/commits/94644ca8aacba4770862554f1eb949c57fc62f9b
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myrescue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/myrescue/package.nix b/pkgs/by-name/my/myrescue/package.nix
index 1f47499c55bb..975599c219f8 100644
--- a/pkgs/by-name/my/myrescue/package.nix
+++ b/pkgs/by-name/my/myrescue/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 myrescue -t $out/bin
+    install -Dm755 myrescue myrescue-bitmap2ppm myrescue-stat -t $out/bin
     installManPage ../doc/myrescue.1
     runHook postInstall
   '';
