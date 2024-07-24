From: "Redhawk18" <redhawk76767676@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add redhawk as a xmrig-mo maintainer
Date: Wed, 24 Jul 2024 04:40:02 +0000
Message-ID: <329574.patch.c5d5a6c83ea5@nixpkgs.nixlore.dev>
In-Reply-To: <329574@nixpkgs.nixlore.dev>
References: <329574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329574/commits/c5d5a6c83ea59817ec7d70b8fc22753649a25146
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 251fc16a08d50a53957c4ac30e0bbf4d0eed0ee8)
---
 pkgs/applications/misc/xmrig/moneroocean.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xmrig/moneroocean.nix b/pkgs/applications/misc/xmrig/moneroocean.nix
index 6a14517bfe64..7137d3068a78 100644
--- a/pkgs/applications/misc/xmrig/moneroocean.nix
+++ b/pkgs/applications/misc/xmrig/moneroocean.nix
@@ -21,6 +21,6 @@ xmrig.overrideAttrs (oldAttrs: rec {
     license = licenses.gpl3Plus;
     mainProgram = "xmrig";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ j0hax ];
+    maintainers = with maintainers; [ j0hax redhawk ];
   };
 })
