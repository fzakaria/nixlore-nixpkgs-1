From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/licenses: add GD License
Date: Thu, 20 Mar 2025 09:38:31 +0000
Message-ID: <391525.patch.44e358fa8179@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/44e358fa8179204b0b689ca3902569db52bea5aa
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This licence is specific to the GD graphics library and roughly
comparable to a two‐clause BSD license. It allows distribution,
modification and derivation, as long as the authors are credited
in user‐accessible supporting documentation.

It is not OSI‐approved and has not been classified by the FSF,
but it is included in the SPDX License List.
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9ca884c690cc..4ab59da9e50f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -654,6 +654,11 @@ lib.mapAttrs mkLicense (
       url = "https://geant4.web.cern.ch/geant4/license/LICENSE.html";
     };
 
+    gd = {
+      spdxId = "GD";
+      fullName = "GD License";
+    };
+
     geogebra = {
       fullName = "GeoGebra Non-Commercial License Agreement";
       url = "https://www.geogebra.org/license";
