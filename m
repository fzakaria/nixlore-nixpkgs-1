From: "fossdd" <fossdd@pwned.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: 3.5.0 -> 3.5.2
Date: Wed, 02 Jul 2025 17:18:15 +0000
Message-ID: <421856.patch.9eeac4744d40@nixpkgs.nixlore.dev>
In-Reply-To: <421856@nixpkgs.nixlore.dev>
References: <421856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421856/commits/9eeac4744d401c45f12f36a6e5a8ba4f43dc92cc
X-GitHub-Login: fossdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.5.1

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.5.2
---
 pkgs/by-name/pm/pmbootstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 609ff67fed80..e05c89017f4a 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "3.5.0";
+  version = "3.5.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "postmarketOS";
     repo = "pmbootstrap";
     tag = version;
-    hash = "sha256-wdJl7DrSm1Jht0KEqZ9+qjqlkE+Y6oBdzEHTCgIGJ84=";
+    hash = "sha256-fkzDVMO0huAuJDJIt0dyNGnRD6Go7XZ/YRv/JMtlbss=";
     domain = "gitlab.postmarketos.org";
   };
 
