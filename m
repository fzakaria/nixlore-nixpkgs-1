From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] varnish77: 7.7.0 -> 7.7.1
Date: Thu, 15 May 2025 07:55:28 +0000
Message-ID: <407283.patch.e790c3b03faa@nixpkgs.nixlore.dev>
In-Reply-To: <407283@nixpkgs.nixlore.dev>
References: <407283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407283/commits/e790c3b03faadaa8e6694ad6165d56d32a212953
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2025/05/13/5
(cherry picked from commit 8e09e92f117a8a1eaab47df4daa06aefe336f34b)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 20f82a117b41..bbc10e531974 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -117,7 +117,7 @@ in
   };
   # EOL 2026-03-15
   varnish77 = common {
-    version = "7.7.0";
-    hash = "sha256-aZSPIVEfgc548JqXFdmodQ6BEWGb1gVaPIYTFaIQtOQ=";
+    version = "7.7.1";
+    hash = "sha256-TAbFyZaApCm3KTT5/VE5Y/fhuoVTszyn7BLIWlwrdRo=";
   };
 }
