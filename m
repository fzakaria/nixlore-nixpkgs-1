From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-loki,promtail: 3.5.0 -> 3.5.1
Date: Wed, 23 Apr 2025 03:42:40 +0000
Message-ID: <401011.patch.9a893f033b59@nixpkgs.nixlore.dev>
In-Reply-To: <401011@nixpkgs.nixlore.dev>
References: <401011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401011/commits/9a893f033b59c327e0ca6d8656e0a5cf91499545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v3.5.1

diff: https://github.com/grafana/loki/compare/v3.5.0...v3.5.1

Co-authored-by: emilylange <git@emilylange.de>
---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index dec858ab3028..f58d97e5934e 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -12,14 +12,14 @@
 }:
 
 buildGoModule rec {
-  version = "3.5.0";
+  version = "3.5.1";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-XQCEdx6jgV4i6CNQVcu4wrABgiZD7WpS0nM+oF6db9k=";
+    hash = "sha256-aDUQe4OJtrmZ9RXvNkS4lDne5fKzrzNm003ElA+IF5U=";
   };
 
   vendorHash = null;
