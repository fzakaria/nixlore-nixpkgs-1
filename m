From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.strawberry-django: 0.47.1 -> 0.50.0
Date: Fri, 06 Dec 2024 19:31:01 +0000
Message-ID: <362541.patch.985d99b0e5c3@nixpkgs.nixlore.dev>
In-Reply-To: <362541@nixpkgs.nixlore.dev>
References: <362541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362541/commits/985d99b0e5c3e4d5213f2f1ae25675637c51701e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strawberry-django/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index ea6326714e57..96213f958388 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.47.1";
+  version = "0.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
-    rev = "v${version}";
-    hash = "sha256-N7/EJ1AQ2xUJCEX6/xtyH1o/CuDzlvrUtpoDLq+H1WU=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-RDDNvrg53y3apf8MiBwzWoZHiFmJmGyerB7zi9J8rks=";
   };
 
   build-system = [
