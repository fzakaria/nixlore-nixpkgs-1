From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-viewer: add meta.mainProgram
Date: Sat, 12 Jul 2025 01:55:44 +0000
Message-ID: <424487.patch.c11642ecfeae@nixpkgs.nixlore.dev>
In-Reply-To: <424487@nixpkgs.nixlore.dev>
References: <424487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424487/commits/c11642ecfeaec5a026924d7878344f1d06bd9c15
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-viewer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/virt-viewer/package.nix b/pkgs/by-name/vi/virt-viewer/package.nix
index 253c5fab2e91..69f9b6fc34f1 100644
--- a/pkgs/by-name/vi/virt-viewer/package.nix
+++ b/pkgs/by-name/vi/virt-viewer/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation rec {
     ];
     platforms = with platforms; linux ++ darwin;
     license = licenses.gpl2;
+    mainProgram = "virt-viewer";
   };
   passthru = {
     updateInfo = {
