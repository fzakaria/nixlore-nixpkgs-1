From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.glean-parser: 16.2.0 -> 17.0.1
Date: Mon, 26 Aug 2024 04:47:55 +0000
Message-ID: <337394.patch.4360f1ecccd1@nixpkgs.nixlore.dev>
In-Reply-To: <337394@nixpkgs.nixlore.dev>
References: <337394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337394/commits/4360f1ecccd195d86ae23f007c52c3e854733835
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glean-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index 1f4de07bed9a..057e9d8e5160 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "glean-parser";
-  version = "16.2.0";
+  version = "17.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "glean_parser";
     inherit version;
-    hash = "sha256-T2eUtBtuacvOruKluDWnTN/kQ9H79OJlasQLpyzCdFg=";
+    hash = "sha256-dko7Wqoi1hABANl6bOWFFWh/Tg0GZgGAAk4xAaUH9YA=";
   };
 
   postPatch = ''
