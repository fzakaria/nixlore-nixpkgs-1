From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mautrix-meta: add eyjhb as maintainer
Date: Fri, 06 Sep 2024 08:33:25 +0000
Message-ID: <340028.patch.3634ef4889ba@nixpkgs.nixlore.dev>
In-Reply-To: <340028@nixpkgs.nixlore.dev>
References: <340028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340028/commits/3634ef4889ba8d93c81a95860fd101773947cc88
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb6458be9e440fb3b046f9e92726279e27af5c60)
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index a698fb6698b9..e96c33cc165a 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -43,7 +43,7 @@ buildGoModule rec {
     homepage = "https://github.com/mautrix/meta";
     description = "Matrix <-> Facebook and Mautrix <-> Instagram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ rutherther ];
+    maintainers = with lib.maintainers; [ rutherther eyjhb ];
     mainProgram = "mautrix-meta";
   };
 }
