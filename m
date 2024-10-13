From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] webdav: add pbsds to maintainers
Date: Sun, 13 Oct 2024 23:32:28 +0000
Message-ID: <348380.patch.1ef1cac17cb1@nixpkgs.nixlore.dev>
In-Reply-To: <348380@nixpkgs.nixlore.dev>
References: <348380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348380/commits/1ef1cac17cb1c06a05370cdbe4e656bbb34d6267
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/webdav/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/webdav/default.nix b/pkgs/servers/webdav/default.nix
index 328345779ff9..70a6be77339a 100644
--- a/pkgs/servers/webdav/default.nix
+++ b/pkgs/servers/webdav/default.nix
@@ -19,7 +19,10 @@ buildGo123Module rec {
     description = "Simple WebDAV server";
     homepage = "https://github.com/hacdias/webdav";
     license = licenses.mit;
-    maintainers = with maintainers; [ pmy ];
+    maintainers = with maintainers; [
+      pmy
+      pbsds
+    ];
     mainProgram = "webdav";
   };
 }
