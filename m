From: "Iggy Ziggy" <iggy.ziggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] immersed-vr version update to 10.1.1, links and hashes
Date: Fri, 29 Mar 2024 10:10:35 +0000
Message-ID: <299955.patch.99abc5065d08@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955/commits/99abc5065d0818fb872569968f82905dae5a8754
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index f9968e4485c3..1b67534fcf90 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -6,15 +6,15 @@
 }:
 let
   pname = "immersed-vr";
-  version = "9.10";
+  version = "10.1.1";
 
   sources = rec {
     x86_64-linux = {
-      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
-      hash = "sha256-Mx8UnV4fZSebj9ah650ZqsL/EIJpM6jl8tYmXJZiJpA=";
+      url = "https://web.archive.org/web/20240325135651/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
+      hash = "sha256-NwO8nJqwLnr4wi+MSoXaJwsPi8zSlFQ8hNsIscdEcw8=";
     };
     x86_64-darwin = {
-      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed.dmg";
+      url = "https://web.archive.org/web/20231227045127/https://static.immersed.com/dl/Immersed.dmg";
       hash = "sha256-CR2KylovlS7zerZIEScnadm4+ENNhib5QnS6z5Ihv1Y=";
     };
     aarch64-darwin = x86_64-darwin;
