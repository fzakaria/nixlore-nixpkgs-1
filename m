From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/typesetting/tex/texpresso/default.nix
Date: Tue, 26 Mar 2024 12:04:50 +0000
Message-ID: <299168.patch.ccd2b1f74037@nixpkgs.nixlore.dev>
In-Reply-To: <299168@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168/commits/ccd2b1f74037c121a06b913da706b1a355f029e2
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Rice <alexrice999@hotmail.co.uk>
---
 pkgs/tools/typesetting/tex/texpresso/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texpresso/default.nix b/pkgs/tools/typesetting/tex/texpresso/default.nix
index 750ac784940b..f057b411219c 100644
--- a/pkgs/tools/typesetting/tex/texpresso/default.nix
+++ b/pkgs/tools/typesetting/tex/texpresso/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    homepage = "https://github.com/let-def/texpresso";
+    inherit (src.meta) homepage;
     description = "Live rendering and error reporting for LaTeX.";
     maintainers = with lib.maintainers; [ nickhu ];
     license = lib.licenses.mit;
