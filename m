From: "Alex Jackson" <contact@ajaxbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/miniflux: add maintainer
Date: Thu, 09 Nov 2023 18:02:20 +0000
Message-ID: <266511.patch.b79bda09074e@nixpkgs.nixlore.dev>
In-Reply-To: <266511@nixpkgs.nixlore.dev>
References: <266511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266511/commits/b79bda09074e57d3dd50b5722b75a92cf32c1925
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds maintainer to miniflux NixOS tests.
---
 maintainers/maintainer-list.nix | 6 ++++++
 nixos/tests/miniflux.nix        | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8a7de50f98dc..05660592eb72 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -588,6 +588,12 @@
     githubId = 4717906;
     name = "Jakub Skokan";
   };
+  ajaxbits = {
+    email = "contact@ajaxbits.com";
+    github = "ajaxbits";
+    githubId = 45179933;
+    name = "Ajax";
+  };
   ajgrf = {
     email = "a@ajgrf.com";
     github = "ajgrf";
diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index a3af53db0e7a..b561449356ea 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -19,7 +19,7 @@ let
 in
 {
   name = "miniflux";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ ajaxbits ];
 
   nodes = {
     default =
