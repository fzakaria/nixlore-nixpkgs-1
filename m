From: "Brendan Szymanski" <bscubed@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dulwich: fix incorrent source rev
Date: Sun, 28 Apr 2024 02:58:52 +0000
Message-ID: <307380.patch.5e5b9e08fb3e@nixpkgs.nixlore.dev>
In-Reply-To: <307380@nixpkgs.nixlore.dev>
References: <307380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307380/commits/5e5b9e08fb3ecf44561e96e390ba67a8efc2ce51
X-GitHub-Login: bscubed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dulwich/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index 35f98ab6eb6d..5ce01aaad1b5 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "dulwich";
-    rev = "refs/tags/${version}";
+    rev = "refs/tags/${pname}-${version}";
     hash = "sha256-bf3ZUMX4afpdTBpFnx0HMyzCNG6V/p4eOl36djxGbtk=";
   };
 
