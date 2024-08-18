From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: 1.26.1 -> 1.26.2
Date: Sun, 18 Aug 2024 16:04:58 +0000
Message-ID: <335635.patch.b5cefb00d8db@nixpkgs.nixlore.dev>
In-Reply-To: <335635@nixpkgs.nixlore.dev>
References: <335635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335635/commits/b5cefb00d8db1e87936e80ef21e468aa6f750a62
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-7347

Changes:
https://nginx.org/en/CHANGES-1.26
(cherry picked from commit a46766ea9190681670e65823a2176ab8359247d4)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 3a6a049c1206..48c1f99b240c 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix args {
-  version = "1.26.1";
-  hash = "sha256-+Rh0aP8usVkmC/1Thnwl/44zRyYjes8ie56HDlPT42s=";
+  version = "1.26.2";
+  hash = "sha256-Yn/ghiCbuoCihToK3Z2VjX673/oahGeleEyaa08D1zg=";
 }
