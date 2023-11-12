From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ansible-core: 2.15.5 -> 2.16.1
Date: Sun, 12 Nov 2023 16:12:20 +0000
Message-ID: <267071.patch.6bcf30fcab09@nixpkgs.nixlore.dev>
In-Reply-To: <267071@nixpkgs.nixlore.dev>
References: <267071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267071/commits/6bcf30fcab0969b04c1ae338271760fda5a38c6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 12002f4933c4..d2a52d9ed64f 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -28,11 +28,11 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.15.5";
+  version = "2.16.1";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jMU5y41DSa8//ZAccHIvenogOuZCfdrJX/31RqbkFgI=";
+    hash = "sha256-T9GzyGI3UHxnET9ncNJHD4dHfNiCRJONEAotD8N7+YY=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
