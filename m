From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] envoy: 1.34.0 -> 1.34.1
Date: Thu, 10 Jul 2025 16:48:19 +0000
Message-ID: <424100.patch.4463156d6292@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/4463156d62920e3a18afe7a69e2cc388660ed957
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/envoyproxy/envoy/releases/tag/v1.34.1
Fixes CVE-2025-46821.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/en/envoy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index ee15b1bc04a6..3391856234dc 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -34,9 +34,9 @@ let
     # However, the version string is more useful for end-users.
     # These are contained in a attrset of their own to make it obvious that
     # people should update both.
-    version = "1.34.0";
-    rev = "d7809ba2b07fd869d49bfb122b27f6a7977b4d94";
-    hash = "sha256-SKdUrBXe0E3fMo73NROFO9Ck5FZidF/awP+QRA5t3VM=";
+    version = "1.34.1";
+    rev = "c435eeccd4201f8d6a200922b166f5dcee08272b";
+    hash = "sha256-oK2GQK6RFGmefTet6F8zSVZE/mMUQTwhwsT6sR/aRHw=";
   };
 
   # these need to be updated for any changes to fetchAttrs
