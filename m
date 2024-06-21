From: "Moritz Hedtke" <moritz.hedtke@stud.tu-darmstadt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] peertube: remove mohe2015 as maintainer
Date: Fri, 21 Jun 2024 10:44:02 +0000
Message-ID: <321477.patch.fea3071335df@nixpkgs.nixlore.dev>
In-Reply-To: <321477@nixpkgs.nixlore.dev>
References: <321477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321477/commits/fea3071335dfcc4486c23b639a4e508edf263af8
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 3c46db2f34b3..9bd96afbbfc7 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -189,6 +189,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3Plus;
     homepage = "https://joinpeertube.org/";
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = with maintainers; [ immae izorkin mohe2015 stevenroose ];
+    maintainers = with maintainers; [ immae izorkin stevenroose ];
   };
 }
