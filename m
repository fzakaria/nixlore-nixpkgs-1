From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gensio: add sarcasticadmin as maintainer
Date: Sun, 13 Apr 2025 18:59:09 +0000
Message-ID: <398422.patch.ad27732aaf89@nixpkgs.nixlore.dev>
In-Reply-To: <398422@nixpkgs.nixlore.dev>
References: <398422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398422/commits/ad27732aaf897964d0d256444a3331f2027e8397
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gensio/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
index 87505e71a2ff..cbcfbd14cd99 100644
--- a/pkgs/development/libraries/gensio/default.nix
+++ b/pkgs/development/libraries/gensio/default.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation rec {
     description = "General Stream I/O";
     homepage = "https://sourceforge.net/projects/ser2net/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ emantor ];
+    maintainers = with maintainers; [
+      emantor
+      sarcasticadmin
+    ];
     mainProgram = "gensiot";
     platforms = platforms.unix;
   };
