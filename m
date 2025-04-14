From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] morphosis: 1.4.1 -> 48.1
Date: Mon, 14 Apr 2025 21:02:40 +0000
Message-ID: <398678.patch.22b3c4a1cddf@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/22b3c4a1cddf2b97f1b72fdb3c559dd55872c91f
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/morphosis/-/compare/v1.4.1..48.1
(cherry picked from commit 8936931884411f05f52957a4c0757c9012031934)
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
