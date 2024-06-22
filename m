From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] convmv: add al3xtjames to maintainers
Date: Sat, 22 Jun 2024 23:58:28 +0000
Message-ID: <321858.patch.d44cc3b61686@nixpkgs.nixlore.dev>
In-Reply-To: <321858@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858/commits/d44cc3b616862d6f1ac872bc447b110a55a0ea07
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convmv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
index b82edc118c77..65fbd85e37d6 100644
--- a/pkgs/by-name/co/convmv/package.nix
+++ b/pkgs/by-name/co/convmv/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Only
       gpl3Only
     ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ al3xtjames ];
     mainProgram = "convmv";
     platforms = platforms.unix;
   };
