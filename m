From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gnome-feeds: add aleksana as maintainer
Date: Tue, 18 Jun 2024 14:48:36 +0000
Message-ID: <320801.patch.46653e00191b@nixpkgs.nixlore.dev>
In-Reply-To: <320801@nixpkgs.nixlore.dev>
References: <320801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320801/commits/46653e00191badde8a1ebb39f31809be3fb22d13
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-feeds/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-feeds/package.nix b/pkgs/by-name/gn/gnome-feeds/package.nix
index 0eb92170255d..e502a17bdbed 100644
--- a/pkgs/by-name/gn/gnome-feeds/package.nix
+++ b/pkgs/by-name/gn/gnome-feeds/package.nix
@@ -86,7 +86,10 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "gfeeds";
     homepage = "https://gitlab.gnome.org/World/gfeeds";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.pbogdan ];
+    maintainers = with lib.maintainers; [
+      pbogdan
+      aleksana
+    ];
     platforms = lib.platforms.linux;
   };
 }
