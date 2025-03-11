From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rubymarshal: 1.2.8 -> 1.2.9
Date: Tue, 11 Mar 2025 08:15:33 +0000
Message-ID: <388919.patch.7a7d0c7228c0@nixpkgs.nixlore.dev>
In-Reply-To: <388919@nixpkgs.nixlore.dev>
References: <388919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388919/commits/7a7d0c7228c07cca7b2f153b33b31dff0acfaf4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rubymarshal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rubymarshal/default.nix b/pkgs/development/python-modules/rubymarshal/default.nix
index 11b1ec990727..9fb780d8e570 100644
--- a/pkgs/development/python-modules/rubymarshal/default.nix
+++ b/pkgs/development/python-modules/rubymarshal/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "rubymarshal";
-  version = "1.2.8";
+  version = "1.2.9";
   pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-8+8KxCjsawlFXd1Bgq/8jY0TSB9l8UHaNMkcqfoz7hs=";
+    sha256 = "sha256-OqTbHV2duO4SmP6O9+tfaSD7fKOJ/PmzX5dUW9eoBBg=";
   };
 
   build-system = [ poetry-core ];
