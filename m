From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firebird_3: add bbenno as maintainer
Date: Tue, 07 Jan 2025 21:44:21 +0000
Message-ID: <371926.patch.7876fb9dd43d@nixpkgs.nixlore.dev>
In-Reply-To: <371926@nixpkgs.nixlore.dev>
References: <371926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371926/commits/7876fb9dd43ded7037820ea8cb1158da1fb4f36e
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/firebird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index a92e14951d38..2fc31f9e49c9 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -10,7 +10,7 @@ let base = {
     changelog = "https://github.com/FirebirdSQL/firebird/blob/master/CHANGELOG.md";
     license = [ "IDPL" "Interbase-1.0" ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ marcweber ];
+    maintainers = with maintainers; [ bbenno marcweber ];
   };
 
   nativeBuildInputs = [ autoreconfHook271 ];
