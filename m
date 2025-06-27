From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.retrying: 1.3.4 -> 1.4.1
Date: Fri, 27 Jun 2025 03:13:47 +0000
Message-ID: <420411.patch.ce904fef3a94@nixpkgs.nixlore.dev>
In-Reply-To: <420411@nixpkgs.nixlore.dev>
References: <420411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420411/commits/ce904fef3a94a633a3965c64ef3624236ed95c41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/retrying/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/retrying/default.nix b/pkgs/development/python-modules/retrying/default.nix
index 11eab85380a6..ebef0e8ee677 100644
--- a/pkgs/development/python-modules/retrying/default.nix
+++ b/pkgs/development/python-modules/retrying/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "retrying";
-  version = "1.3.4";
+  version = "1.4.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NF2oxXZb2YKx0ZFd65EC/T0fetFr2EqXALhfZNJOjz4=";
+    hash = "sha256-TSBuDtKv9e8vPNhnq7lRHp6PMRJ8Wsog8dUkbkdpA7A=";
   };
 
   propagatedBuildInputs = [ six ];
