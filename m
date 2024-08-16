From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dokuwiki: add e1mo as maintainer
Date: Fri, 16 Aug 2024 15:00:32 +0000
Message-ID: <335136.patch.0160c36e944b@nixpkgs.nixlore.dev>
In-Reply-To: <335136@nixpkgs.nixlore.dev>
References: <335136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335136/commits/0160c36e944b04e3fcddeb3f67b6804f12d6f90b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e94d59e8e2afc4951ae81294e9b7cce93e58c1d8)
---
 pkgs/servers/web-apps/dokuwiki/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/dokuwiki/default.nix b/pkgs/servers/web-apps/dokuwiki/default.nix
index 2002cab426b1..6464463924f0 100644
--- a/pkgs/servers/web-apps/dokuwiki/default.nix
+++ b/pkgs/servers/web-apps/dokuwiki/default.nix
@@ -86,6 +86,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     homepage = "https://www.dokuwiki.org";
     platforms = platforms.all;
-    maintainers = with maintainers; [ _1000101 ];
+    maintainers = with maintainers; [
+      _1000101
+      e1mo
+    ];
   };
 }
