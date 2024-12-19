From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-pglock: 1.7.0 -> 1.7.1
Date: Thu, 19 Dec 2024 07:25:17 +0000
Message-ID: <366446.patch.fef16d676635@nixpkgs.nixlore.dev>
In-Reply-To: <366446@nixpkgs.nixlore.dev>
References: <366446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366446/commits/fef16d676635a7868938b3d88a669966543e28d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pglock/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-pglock/default.nix b/pkgs/development/python-modules/django-pglock/default.nix
index 7db93173c742..16500e9515e4 100644
--- a/pkgs/development/python-modules/django-pglock/default.nix
+++ b/pkgs/development/python-modules/django-pglock/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-pglock";
-  version = "1.7.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Opus10";
+    owner = "AmbitionEng";
     repo = "django-pglock";
     tag = version;
-    hash = "sha256-7PBZvI4OTDIZjjLWnfOwGAdEJr3D6snmR20hPboLvXc=";
+    hash = "sha256-WbifapA2A0grxePozwDSPzREIzmgBV+V5wpA9jeYfJ8=";
   };
 
   build-system = [ poetry-core ];
@@ -30,8 +30,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Postgres advisory locks, table locks, and blocking lock management";
-    homepage = "https://github.com/Opus10/django-pglock";
-    changelog = "https://github.com/Opus10/django-pglock/blob/${version}/CHANGELOG.md";
+    homepage = "https://github.com/AmbitionEng/django-pglock";
+    changelog = "https://github.com/AmbitionEng/django-pglock/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jopejoe1 ];
   };
