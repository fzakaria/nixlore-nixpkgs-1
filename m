From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] grafana-loki,promtail: 2.8.4 -> 2.8.6
Date: Mon, 30 Oct 2023 18:39:36 +0000
Message-ID: <264417.patch.5b71c3c14ca4@nixpkgs.nixlore.dev>
In-Reply-To: <264417@nixpkgs.nixlore.dev>
References: <264417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264417/commits/5b71c3c14ca41b2fe9ed64ed59dfedd612f190d0
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v2.8.6
https://github.com/grafana/loki/blob/v2.8.6/CHANGELOG.md
diff: https://github.com/grafana/loki/compare/v2.8.5...v2.8.6

https://github.com/grafana/loki/releases/tag/v2.8.5
https://github.com/grafana/loki/blob/v2.8.5/CHANGELOG.md
diff: https://github.com/grafana/loki/compare/v2.8.4...v2.8.5
---
 pkgs/servers/monitoring/loki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index 407aa5fc5f73..295811cde7eb 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -8,14 +8,14 @@
 }:
 
 buildGoModule rec {
-  version = "2.8.4";
+  version = "2.8.6";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-imMtVjDOkm+cFjyKbP/QNUTYLoLo8TbDQroT0fvbe10=";
+    hash = "sha256-tOHzFCG3dK7e4XSM1O59RmIhWwImCKxQ2E/4g+v9TlQ=";
   };
 
   vendorHash = null;
