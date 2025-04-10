From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.niaarm: relax plotly
Date: Thu, 10 Apr 2025 19:31:41 +0000
Message-ID: <397787.patch.0634c36ef677@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787/commits/0634c36ef6778020923407c82eb619122cfe1d5a
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaarm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index 040c37f529e9..cc03e0df85e0 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "numpy"
     "scikit-learn"
+    "plotly"
   ];
 
   build-system = [ poetry-core ];
