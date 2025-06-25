From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansible: add maintainer robsliwi
Date: Wed, 25 Jun 2025 18:42:35 +0000
Message-ID: <419999.patch.e04293de5206@nixpkgs.nixlore.dev>
In-Reply-To: <419999@nixpkgs.nixlore.dev>
References: <419999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419999/commits/e04293de520624b91a2b23b637034d0c1ad762db
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix    | 1 +
 pkgs/development/python-modules/ansible/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index e980cd4542a9..05f9c46b1fc7 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -107,6 +107,7 @@ buildPythonPackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       HarisDotParis
+      robsliwi
     ];
   };
 }
diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 9ac58aac6a9d..097298a3aff9 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -96,6 +96,7 @@ buildPythonPackage {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       HarisDotParis
+      robsliwi
     ];
   };
 }
