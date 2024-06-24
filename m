From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.vcard: 0.15.4 -> 0.16.1
Date: Mon, 24 Jun 2024 17:30:04 +0000
Message-ID: <322221.patch.6af23409489d@nixpkgs.nixlore.dev>
In-Reply-To: <322221@nixpkgs.nixlore.dev>
References: <322221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322221/commits/6af23409489da031b59b4c7eb595871579d1acf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 41fecf60da03..c6cf63dfddbb 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -9,7 +9,7 @@
   pythonOlder,
 }:
 let
-  version = "0.15.4";
+  version = "0.16.1";
 in
 buildPythonPackage {
   inherit version;
@@ -23,7 +23,7 @@ buildPythonPackage {
     owner = "engmark";
     repo = "vcard";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7GNq6PoWZgwhhpxhWOkUEpqckeSfzocex1ZGN9CTJyo=";
+    hash = "sha256-cz1WF8LQsyJwcVKMSWmFb6OB/JWyfc2FgcOT3jJ45Cg=";
   };
 
   propagatedBuildInputs = [ python-dateutil ];
