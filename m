From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-monitor-query: 1.3.0 -> 1.4.0
Date: Wed, 24 Jul 2024 12:50:45 +0000
Message-ID: <329646.patch.4f653b6880d0@nixpkgs.nixlore.dev>
In-Reply-To: <329646@nixpkgs.nixlore.dev>
References: <329646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329646/commits/4f653b6880d0acbb37f7dee45d28ffa6106662b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-monitor-query/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-monitor-query/default.nix b/pkgs/development/python-modules/azure-monitor-query/default.nix
index 775bb82180e3..f4d0870e8180 100644
--- a/pkgs/development/python-modules/azure-monitor-query/default.nix
+++ b/pkgs/development/python-modules/azure-monitor-query/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "azure-monitor-query";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-629Un2FJr0SExRq/m7tmEjn1eBRfi+9lSFWXbu9CL+Y=";
+    hash = "sha256-aZxvPFlC8J2pjO8nP/u3QDkE7EP5PA1j8Qo2e0R54Ak=";
   };
 
   nativeBuildInputs = [ setuptools ];
