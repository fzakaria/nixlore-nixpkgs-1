From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fixup! godot: package export templates
Date: Tue, 22 Apr 2025 18:24:15 +0000
Message-ID: <400897.patch.1a8f4e478c98@nixpkgs.nixlore.dev>
In-Reply-To: <400897@nixpkgs.nixlore.dev>
References: <400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400897/commits/1a8f4e478c98e4394fdf2c92381704618a004020
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index ff75a9620d8b..40a4682bfd00 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -394,7 +394,7 @@ let
                     include_filter=""
                     exclude_filter=""
                     [preset.0.options]
-                    __empty=""
+                    binary_format/architecture="${arch}"
                     EOF
                   ''
                   + lib.optionalString withMono ''
