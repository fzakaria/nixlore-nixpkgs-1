From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-beautifulsoup4: 4.12.0.20250204 -> 4.12.0.20250516
Date: Thu, 22 May 2025 23:37:06 +0000
Message-ID: <409957.patch.6d062d657a11@nixpkgs.nixlore.dev>
In-Reply-To: <409957@nixpkgs.nixlore.dev>
References: <409957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409957/commits/6d062d657a11f00ef0eb1c161c3cc2d3b7be8b5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-beautifulsoup4/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-beautifulsoup4/default.nix b/pkgs/development/python-modules/types-beautifulsoup4/default.nix
index bc14576f7a57..6a56dd74bdaa 100644
--- a/pkgs/development/python-modules/types-beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/types-beautifulsoup4/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "types-beautifulsoup4";
-  version = "4.12.0.20250204";
+  version = "4.12.0.20250516";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_beautifulsoup4";
     inherit version;
-    hash = "sha256-8IPY7cvQEnn4w5lbVs//LQHxu4lMO1AroRjTb7vElb8=";
+    hash = "sha256-qhndc7M7cNYpat+S2oq4oMlFxQfm+31dtVNBXMd7QX4=";
   };
 
   build-system = [ setuptools ];
