From: "Iggy Ziggy" <iggy.ziggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] update to version v10.2.0
Date: Fri, 29 Mar 2024 10:10:36 +0000
Message-ID: <299955.patch.9d5758d9be12@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955/commits/9d5758d9be12d9a325f46fad32941a4bbcee5ba4
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++++
 pkgs/by-name/im/immersed-vr/package.nix | 10 +++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a8177c11ed38..396bc46d7ec8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8297,6 +8297,12 @@
     githubId = 55025025;
     name = "Feather Lin";
   };
+  iggyZiggy = {
+    email = "iggy.ziggy@gmail.com";
+    github = "iggyZiggy";
+    githubId = 4414394;
+    name = "Iggy Ziggy";
+  };
   igsha = {
     email = "igor.sharonov@gmail.com";
     github = "igsha";
diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index 1b67534fcf90..45e1a2b19525 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -6,16 +6,16 @@
 }:
 let
   pname = "immersed-vr";
-  version = "10.1.1";
+  version = "10.2.0";
 
   sources = rec {
     x86_64-linux = {
-      url = "https://web.archive.org/web/20240325135651/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
-      hash = "sha256-NwO8nJqwLnr4wi+MSoXaJwsPi8zSlFQ8hNsIscdEcw8=";
+      url = "https://web.archive.org/web/20240411143649/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
+      hash = "sha256-ZY9pwOryADkpbMLx1w5Lymx6iQ0BhIrFAAvy47wLnQ8=";
     };
     x86_64-darwin = {
-      url = "https://web.archive.org/web/20231227045127/https://static.immersed.com/dl/Immersed.dmg";
-      hash = "sha256-CR2KylovlS7zerZIEScnadm4+ENNhib5QnS6z5Ihv1Y=";
+      url = "https://web.archive.org/web/20240411144415/https://static.immersed.com/dl/Immersed.dmg";
+      hash = "sha256-MdRJAo85xAB8OEgdQf0BjfORwSLIwtpOVwJ5qWfpXJY=";
     };
     aarch64-darwin = x86_64-darwin;
   };
