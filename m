From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_25: 2.25.3 -> 2.25.4
Date: Sun, 19 Jan 2025 06:41:53 +0000
Message-ID: <374964.patch.7ba58561e903@nixpkgs.nixlore.dev>
In-Reply-To: <374964@nixpkgs.nixlore.dev>
References: <374964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374964/commits/7ba58561e903e07b1c196cee19bd0a28f486993b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 58c1d47c78a7..5abbfb440ca2 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -179,8 +179,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_25 = common {
-    version = "2.25.3";
-    hash = "sha256-T+wFMm3cj8pGJSwXmPuxG5pz+1gRDJoToF9OBxtzocA=";
+    version = "2.25.4";
+    hash = "sha256-cB/1vIYk8LWvL71hiKFu8froJHTUAfsYOOxBlBeNglI=";
     self_attribute_name = "nix_2_25";
   };
 
