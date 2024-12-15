From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixVersions.nix_2_24: 2.24.10 -> 2.24.11
Date: Sun, 15 Dec 2024 10:54:05 +0000
Message-ID: <365335.patch.788f065f63fa@nixpkgs.nixlore.dev>
In-Reply-To: <365335@nixpkgs.nixlore.dev>
References: <365335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365335/commits/788f065f63fa180b6d034f8825ed2cf22a2970f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix/compare/2.24.10...2.24.11
(cherry picked from commit b7a81b0f592f755c928870873c18661fff90bc51)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index ad9892ab0ebf..4c2a20ba45de 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -210,8 +210,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_24 = common {
-    version = "2.24.10";
-    hash = "sha256-XdeVy1/d6DEIYb3nOA6JIYF4fwMKNxtwJMgT3pHi+ko=";
+    version = "2.24.11";
+    hash = "sha256-ZizmbJM+DbhkaizxbjKg9fNfMrxh3PfAZ6jApQrazks=";
     self_attribute_name = "nix_2_24";
   };
 
