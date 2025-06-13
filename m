From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: support paperless_ngx component
Date: Fri, 13 Jun 2025 03:52:22 +0000
Message-ID: <416323.patch.1f39f0299b7c@nixpkgs.nixlore.dev>
In-Reply-To: <416323@nixpkgs.nixlore.dev>
References: <416323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416323/commits/1f39f0299b7c38d77c4b080a6c6f8ed936d8560d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4978c73f54ae..ea9a8465a342 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4334,7 +4334,8 @@
       ];
     "paperless_ngx" =
       ps: with ps; [
-      ]; # missing inputs: pypaperless
+        pypaperless
+      ];
     "pcs_lighting" =
       ps: with ps; [
       ];
@@ -7368,6 +7369,7 @@
     "panasonic_viera"
     "pandora"
     "panel_custom"
+    "paperless_ngx"
     "peblar"
     "peco"
     "pegel_online"
