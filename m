From: "Iggy Ziggy" <iggy.ziggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] update to version v10.2.0
Date: Fri, 29 Mar 2024 10:10:37 +0000
Message-ID: <299955.patch.26605123edc7@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955/commits/26605123edc7a30c80b44dc06468c22bacdfb640
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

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
