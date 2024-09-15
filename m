From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: 2.17.3 -> 2.17.4
Date: Sun, 15 Sep 2024 04:36:40 +0000
Message-ID: <341974.patch.21df0eccaef9@nixpkgs.nixlore.dev>
In-Reply-To: <341974@nixpkgs.nixlore.dev>
References: <341974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341974/commits/21df0eccaef922b4acb304693485ed2c3b29cbd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 4933ca6ee46f..fc0e5f9ab36e 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -30,12 +30,12 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.17.3";
+  version = "2.17.4";
 
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-kXVXBlM5/jbnB46b6kfu+rbWh3871DX6Xw12bQTFhIU=";
+    hash = "sha256-RKHzAHZ5ZTa6JFXK0Y025ihw8E5jLjyi6+lw176s8k0=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
