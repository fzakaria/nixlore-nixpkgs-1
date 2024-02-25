From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] maintainer to maintainers
Date: Sun, 25 Feb 2024 14:58:01 +0000
Message-ID: <291370.patch.a7fcabfb9452@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/a7fcabfb945239a70a2a2bfe22b090eed1ae28d6
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboprf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
index 4567431a1198..bd3df03f7368 100644
--- a/pkgs/by-name/li/liboprf/package.nix
+++ b/pkgs/by-name/li/liboprf/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
     homepage = "https://github.com/stef/liboprf";
     license = licenses.lgpl3;
-    maintainer = [ maintainers.gepardgame ];
+    maintainers = [ maintainers.gepardgame ];
   };
 }
