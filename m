From: "Tibso" <thibaut.dls28@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib/licenses: add amulet
Date: Fri, 04 Jul 2025 15:55:44 +0000
Message-ID: <422452.patch.322328e4b2db@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/322328e4b2db1287661b3491934b7979db762ff2
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <hi@pluie.me>
---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..596ca74699b6 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -117,6 +117,14 @@ lib.mapAttrs mkLicense (
       fullName = "Academy of Motion Picture Arts and Sciences BSD";
     };
 
+    amulet = {
+      fullName = "Amulet Team License 1.0.0";
+      url = "https://github.com/Amulet-Team/Amulet-NBT/blob/4.0/LICENSE";
+      free = false;
+      # Amulet Team License is based on Polyform Shield which allows non-competitive distribution
+      redistributable = true;
+    };
+
     aom = {
       fullName = "Alliance for Open Media Patent License 1.0";
       url = "https://aomedia.org/license/patent-license/";
