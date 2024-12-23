From: "SherfeyInv" <SherfeyInv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: pkgs/servers/jellyseerr/package.json to reduce vulnerabilities
Date: Mon, 23 Dec 2024 04:58:50 +0000
Message-ID: <367559.patch.51420b6ea80e@nixpkgs.nixlore.dev>
In-Reply-To: <367559@nixpkgs.nixlore.dev>
References: <367559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367559/commits/51420b6ea80e3e23439489475bb5461bdca3dfa4
X-GitHub-Login: SherfeyInv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following vulnerabilities are fixed with an upgrade:
- https://snyk.io/vuln/SNYK-JS-NEXT-8520073
---
 pkgs/servers/jellyseerr/package.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/jellyseerr/package.json b/pkgs/servers/jellyseerr/package.json
index 6e97347f75b7..874f3a7bcefe 100644
--- a/pkgs/servers/jellyseerr/package.json
+++ b/pkgs/servers/jellyseerr/package.json
@@ -63,7 +63,7 @@
     "gravatar-url": "3.1.0",
     "intl": "1.2.5",
     "lodash": "4.17.21",
-    "next": "12.3.4",
+    "next": "14.2.15",
     "node-cache": "5.1.2",
     "node-gyp": "9.3.1",
     "node-schedule": "2.1.1",
