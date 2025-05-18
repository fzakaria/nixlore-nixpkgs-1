From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] e2fsprogs: add usertam to maintainers
Date: Sun, 18 May 2025 11:19:02 +0000
Message-ID: <408333.patch.4df1e89189c2@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333/commits/4df1e89189c24491a025c693c66293da8c557827
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e2/e2fsprogs/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
index f15165ed17fb..6f59d697a64f 100644
--- a/pkgs/by-name/e2/e2fsprogs/package.nix
+++ b/pkgs/by-name/e2/e2fsprogs/package.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation rec {
       [ -e $out/success ]
     '';
   };
+
   meta = {
     homepage = "https://e2fsprogs.sourceforge.net/";
     changelog = "https://e2fsprogs.sourceforge.net/e2fsprogs-release.html#${version}";
@@ -128,6 +129,6 @@ stdenv.mkDerivation rec {
       mit # lib/et, lib/ss
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ usertam ];
   };
 }
