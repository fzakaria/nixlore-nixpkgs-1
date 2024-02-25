From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Corrected maintainer
Date: Sun, 25 Feb 2024 14:58:00 +0000
Message-ID: <291370.patch.a7a98fca7cd9@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/a7a98fca7cd98f5f2a8062ca82f8526f6116f97e
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboprf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
index 607e413e2acf..4567431a1198 100644
--- a/pkgs/by-name/li/liboprf/package.nix
+++ b/pkgs/by-name/li/liboprf/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
     homepage = "https://github.com/stef/liboprf";
     license = licenses.lgpl3;
-    maintainer = [ gepardgame ];
+    maintainer = [ maintainers.gepardgame ];
   };
 }
