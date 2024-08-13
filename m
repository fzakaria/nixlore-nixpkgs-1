From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.schwifty: 2024.6.1 -> 2024.8.1
Date: Tue, 13 Aug 2024 17:19:05 +0000
Message-ID: <334437.patch.954f1606a9c6@nixpkgs.nixlore.dev>
In-Reply-To: <334437@nixpkgs.nixlore.dev>
References: <334437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334437/commits/954f1606a9c6836c1313966ff28bd78697f226c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schwifty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index 6a3c7d25f9cf..793627bb3c61 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "schwifty";
-  version = "2024.6.1";
+  version = "2024.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-32+YpDIXcgldwtxU5s9V6cong70EiyEgf9QCNYdEvp0=";
+    hash = "sha256-XWdB0yGYKxz2PJVNbXpNnsG/SaF3ysZn8JjrDn/rZ7w=";
   };
 
   build-system = [
