From: "fossdd" <fossdd@pwned.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pmbootstrap: 3.5.0 -> 3.5.2
Date: Fri, 04 Jul 2025 12:36:15 +0000
Message-ID: <422404.patch.d74fa287e1f1@nixpkgs.nixlore.dev>
In-Reply-To: <422404@nixpkgs.nixlore.dev>
References: <422404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422404/commits/d74fa287e1f1502ad51a80733107e2b030c0c63a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.5.1

https://gitlab.postmarketos.org/postmarketOS/pmbootstrap/-/tags/3.5.2
(cherry picked from commit 9eeac4744d401c45f12f36a6e5a8ba4f43dc92cc)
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
 
