From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morphosis: 1.4.1 -> 48.1
Date: Sat, 29 Mar 2025 05:01:34 +0000
Message-ID: <394190.patch.893693188441@nixpkgs.nixlore.dev>
In-Reply-To: <394190@nixpkgs.nixlore.dev>
References: <394190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394190/commits/8936931884411f05f52957a4c0757c9012031934
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/morphosis/-/compare/v1.4.1..48.1
---
 pkgs/by-name/mo/morphosis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/morphosis/package.nix b/pkgs/by-name/mo/morphosis/package.nix
index 7a9271d4dcd5..72eae1709170 100644
--- a/pkgs/by-name/mo/morphosis/package.nix
+++ b/pkgs/by-name/mo/morphosis/package.nix
@@ -20,15 +20,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "morphosis";
-  version = "1.4.1";
+  version = "48.1";
   pyproject = false;
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "morphosis";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ZpxenBqC5qr7yNwjld0u7gSBQfL7Kpa4FWE9gkzG0hg=";
+    tag = version;
+    hash = "sha256-8Z1c0TtMAOPxzaFhEHDURTk2islHky8B/EIAdmj5hE0=";
   };
 
   strictDeps = true;
