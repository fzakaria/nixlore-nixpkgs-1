From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-loki: 2.8.6 -> 2.8.7
Date: Tue, 12 Dec 2023 23:30:10 +0000
Message-ID: <273853.patch.7962ed2e286c@nixpkgs.nixlore.dev>
In-Reply-To: <273853@nixpkgs.nixlore.dev>
References: <273853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273853/commits/7962ed2e286c3b8fd410914d28bea6a22dbbe23f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v2.8.7
https://github.com/grafana/loki/blob/v2.8.7/CHANGELOG.md
diff: https://github.com/grafana/loki/compare/v2.8.6...v2.8.7
---
 pkgs/servers/monitoring/loki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 295811cde7eb..c90d1c5429a8 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -8,14 +8,14 @@
 }:
 
 buildGoModule rec {
-  version = "2.8.6";
+  version = "2.8.7";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-tOHzFCG3dK7e4XSM1O59RmIhWwImCKxQ2E/4g+v9TlQ=";
+    hash = "sha256-aS7TcfpD1jUgEEy/XTLn2LqN3VG70rvLoJta2AG5eHY=";
   };
 
   vendorHash = null;
