From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynvim-pp: 0-unstable-2025-02-08 -> 0-unstable-2025-05-29
Date: Sat, 28 Jun 2025 14:02:05 +0000
Message-ID: <420769.patch.060e1b1e4790@nixpkgs.nixlore.dev>
In-Reply-To: <420769@nixpkgs.nixlore.dev>
References: <420769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420769/commits/060e1b1e479086175ef86c082942c15cf0426d23
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ms-jpq/pynvim_pp/compare/781f6beda5f5966857792af040d5e2ecff5467e4...6beffc4f479360489481705dc23a9ebd54f0c17d
---
 pkgs/development/python-modules/pynvim-pp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynvim-pp/default.nix b/pkgs/development/python-modules/pynvim-pp/default.nix
index f41d69a8c387..88226e8893ba 100644
--- a/pkgs/development/python-modules/pynvim-pp/default.nix
+++ b/pkgs/development/python-modules/pynvim-pp/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage {
   pname = "pynvim-pp";
-  version = "0-unstable-2025-02-08";
+  version = "0-unstable-2025-05-29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ms-jpq";
     repo = "pynvim_pp";
-    rev = "781f6beda5f5966857792af040d5e2ecff5467e4";
-    hash = "sha256-ggZqlaCP9WNECO+eRwi968EvQb8zuHCic6+9Zngsd24=";
+    rev = "6beffc4f479360489481705dc23a9ebd54f0c17d";
+    hash = "sha256-5QDqH+oOx7mANxTseszr7+kXCdu+vUWqwTgXxE2GhnA=";
   };
 
   build-system = [ setuptools ];
