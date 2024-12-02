From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-allowed-hosts: 1.1.2 -> 1.2.0
Date: Mon, 02 Dec 2024 16:02:22 +0000
Message-ID: <361132.patch.2596f0e21c13@nixpkgs.nixlore.dev>
In-Reply-To: <361132@nixpkgs.nixlore.dev>
References: <361132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361132/commits/2596f0e21c134c219c70b059684275b052778789
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-allowed-hosts/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-allowed-hosts/default.nix b/pkgs/development/python-modules/flask-allowed-hosts/default.nix
index 0d50d9fda344..f621ee2b81fc 100644
--- a/pkgs/development/python-modules/flask-allowed-hosts/default.nix
+++ b/pkgs/development/python-modules/flask-allowed-hosts/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "flask-allowed-hosts";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "flask_allowed_hosts";
-    hash = "sha256-l25bZlJkOVI+S+HtAK22ZGULP95evx2NASA9ViIax7Q=";
+    hash = "sha256-LL0Vm33R0BYo8IKyjAzpvO7ls4EfcPx3cx3OU6OsE6s=";
   };
 
   build-system = [ setuptools ];
