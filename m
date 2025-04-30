From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetty_12: 12.0.14 -> 12.0.19
Date: Wed, 30 Apr 2025 19:54:48 +0000
Message-ID: <403143.patch.5e6fec9b68c8@nixpkgs.nixlore.dev>
In-Reply-To: <403143@nixpkgs.nixlore.dev>
References: <403143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403143/commits/5e6fec9b68c873e5acc6659bb239ea3bd2b3b94c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.14
https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.15
https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.16
https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.17
https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.18
https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.19
---
 pkgs/servers/http/jetty/12.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/jetty/12.x.nix b/pkgs/servers/http/jetty/12.x.nix
index 6deb6b024555..d2447c3c162d 100644
--- a/pkgs/servers/http/jetty/12.x.nix
+++ b/pkgs/servers/http/jetty/12.x.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "12.0.14";
-  hash = "sha256-Ps8pVq377QLFyQZg6AoyEr1G9PonFaVxOCD69/VTGEY=";
+  version = "12.0.19";
+  hash = "sha256-rURjebDGDVNILjrim8zBTp5SvIFkWKxpC+oi8b5FTj8=";
 }
