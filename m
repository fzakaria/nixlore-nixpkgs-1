From: "boralg" <thinnrthinkr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: rename thinnerthinker -> boralg
Date: Sat, 18 Jan 2025 17:51:36 +0000
Message-ID: <374853.patch.b331d661de5d@nixpkgs.nixlore.dev>
In-Reply-To: <374853@nixpkgs.nixlore.dev>
References: <374853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374853/commits/b331d661de5d58572e44d388cd81895d1e645b94
X-GitHub-Login: boralg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 10 +++++-----
 pkgs/by-name/re/repomix/package.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5b5634a67887..b24d1ca4e1aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3211,6 +3211,11 @@
     matrix = "@boozedog:matrix.org";
     name = "David A. Buser";
   };
+  boralg = {
+    name = "boralg";
+    github = "boralg";
+    githubId = 144260188;
+  };
   borisbabic = {
     email = "boris.ivan.babic@gmail.com";
     github = "borisbabic";
@@ -22648,11 +22653,6 @@
     github = "thilobillerbeck";
     githubId = 7442383;
   };
-  thinnerthinker = {
-    name = "thinnerthinker";
-    github = "thinnerthinker";
-    githubId = 144260188;
-  };
   thled = {
     name = "Thomas Le Duc";
     email = "dev@tleduc.de";
diff --git a/pkgs/by-name/re/repomix/package.nix b/pkgs/by-name/re/repomix/package.nix
index d5c5e01cab0c..70f9a692626d 100644
--- a/pkgs/by-name/re/repomix/package.nix
+++ b/pkgs/by-name/re/repomix/package.nix
@@ -37,7 +37,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/yamadashy/repomix";
     changelog = "https://github.com/yamadashy/repomix/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ thinnerthinker ];
+    maintainers = with lib.maintainers; [ boralg ];
     mainProgram = "repomix";
   };
 }
