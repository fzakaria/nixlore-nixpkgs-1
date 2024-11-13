From: "bodby" <baraa.homsi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] shantell-sans: fix formatting
Date: Wed, 13 Nov 2024 08:55:32 +0000
Message-ID: <355623.patch.2bc45b140bbd@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/2bc45b140bbd2ef682b3ae8237126db92b86e3a3
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/shantell-sans/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
index 5636b209db68..fbfd8dd3a2bf 100644
--- a/pkgs/data/fonts/shantell-sans/default.nix
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -1,4 +1,8 @@
-{ lib, fetchzip, stdenvNoCC }:
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "shantell-sans";
