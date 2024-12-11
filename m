From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_25: 2.25.2 -> 2.25.3
Date: Wed, 11 Dec 2024 08:52:03 +0000
Message-ID: <364175.patch.b581253d6e97@nixpkgs.nixlore.dev>
In-Reply-To: <364175@nixpkgs.nixlore.dev>
References: <364175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364175/commits/b581253d6e977015fef1532dac9e08529eb9fec8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix/compare/2.25.2...2.25.3
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6581ed973afb..c29c7be87f87 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -179,8 +179,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_25 = common {
-    version = "2.25.2";
-    hash = "sha256-MZNpb4awWHXU+kGmH58VUB7M9l6UVo33riuQLTbMh4E=";
+    version = "2.25.3";
+    hash = "sha256-T+wFMm3cj8pGJSwXmPuxG5pz+1gRDJoToF9OBxtzocA=";
     self_attribute_name = "nix_2_25";
   };
 
