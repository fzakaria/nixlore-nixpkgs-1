From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sphinx-multiversion: Fix homepage urls
Date: Fri, 15 Nov 2024 17:04:06 +0000
Message-ID: <356225.patch.18c9dbc34f05@nixpkgs.nixlore.dev>
In-Reply-To: <356225@nixpkgs.nixlore.dev>
References: <356225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356225/commits/18c9dbc34f0546e7e6b61eaa6db5c9ac103262b4
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-multiversion/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-multiversion/default.nix b/pkgs/development/python-modules/sphinx-multiversion/default.nix
index 754f8038cc59..9b6d60c7b139 100644
--- a/pkgs/development/python-modules/sphinx-multiversion/default.nix
+++ b/pkgs/development/python-modules/sphinx-multiversion/default.nix
@@ -28,8 +28,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Sphinx extension for building self-hosted versioned docs.";
-    homepage = "https://holzhaus.github.io/sphinx-multiversion";
-    changelog = "https://github.com/Holzhaus/sphinx-multiversion/releases/tag/v${version}";
+    homepage = "https://sphinx-contrib.github.io/multiversion";
+    changelog = "https://github.com/sphinx-contrib/multiversion/releases/tag/v${version}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ cynerd ];
   };
