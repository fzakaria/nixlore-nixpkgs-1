From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] biboumi: update homepage
Date: Sat, 23 Mar 2024 20:46:56 +0000
Message-ID: <298443.patch.729f88e07f6f@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/729f88e07f6febd46949b7cc35d9f978a0a59b4c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/biboumi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/xmpp/biboumi/default.nix b/pkgs/servers/xmpp/biboumi/default.nix
index 9d63356abd6b..e18994c526bb 100644
--- a/pkgs/servers/xmpp/biboumi/default.nix
+++ b/pkgs/servers/xmpp/biboumi/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "Modern XMPP IRC gateway";
     mainProgram = "biboumi";
     platforms = platforms.unix;
-    homepage = "https://lab.louiz.org/louiz/biboumi";
+    homepage = "https://biboumi.louiz.org/";
     license = licenses.zlib;
     maintainers = [ maintainers.woffs ];
   };
