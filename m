From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] chafa: add prince213 to maintainers
Date: Sun, 06 Jul 2025 13:02:19 +0000
Message-ID: <422935.patch.91c0852eb8cd@nixpkgs.nixlore.dev>
In-Reply-To: <422935@nixpkgs.nixlore.dev>
References: <422935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422935/commits/91c0852eb8cd3249e25700a5ee08c6e28d106322
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aea15652b722f601fb3a3f88e4605285e0c6b540)
---
 pkgs/by-name/ch/chafa/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index ef46ea903727..326afa37a5db 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -77,7 +77,10 @@ stdenv.mkDerivation rec {
     homepage = "https://hpjansson.org/chafa/";
     license = licenses.lgpl3Plus;
     platforms = platforms.all;
-    maintainers = [ maintainers.mog ];
+    maintainers = with maintainers; [
+      mog
+      prince213
+    ];
     mainProgram = "chafa";
   };
 }
