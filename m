From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.recurring-ical-events: 3.9.0 -> 3.10.3
Date: Sat, 12 Dec 2026 02:42:56 +0000
Message-ID: <601137.patch.49d2bfbedaff@nixpkgs.nixlore.dev>
In-Reply-To: <601137@nixpkgs.nixlore.dev>
References: <601137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601137/commits/49d2bfbedaffcc29c4fd2bfb4c5b1cfb47061e60
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCalendar/recurring-ical-events/compare/v3.9.0...v3.10.3

Changelog: https://github.com/PyCalendar/recurring-ical-events/blob/v3.10.3/docs/changelog.md
---
 .../python-modules/recurring-ical-events/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index 5d2696e2e781..3f1d85a06cb8 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "recurring-ical-events";
-  version = "3.9.0";
+  version = "3.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "niccokunzmann";
-    repo = "python-recurring-ical-events";
+    owner = "PyCalendar";
+    repo = "recurring-ical-events";
     tag = "v${version}";
-    hash = "sha256-hBZg1u6JtWGC+l1D1M18al6OQ298Z76tkiqYrBQYIzQ=";
+    hash = "sha256-MIqmAfiUryeN9WhHm6TKAVw9wyitdh5pb711mUUX/Ss=";
   };
 
   postPatch = ''
@@ -54,9 +54,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "recurring_ical_events" ];
 
   meta = {
-    changelog = "https://github.com/niccokunzmann/python-recurring-ical-events/blob/${src.tag}/docs/changelog.md";
+    changelog = "https://github.com/PyCalendar/recurring-ical-events/blob/${src.tag}/docs/changelog.md";
     description = "Repeat ICalendar events by RRULE, RDATE and EXDATE";
-    homepage = "https://github.com/niccokunzmann/python-recurring-ical-events";
+    homepage = "https://github.com/PyCalendar/recurring-ical-events";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
