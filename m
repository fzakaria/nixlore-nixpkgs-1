From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pglock: 1.7.1 -> 1.7.2
Date: Fri, 16 May 2025 13:09:29 +0000
Message-ID: <407621.patch.a4f0eb2ef1ef@nixpkgs.nixlore.dev>
In-Reply-To: <407621@nixpkgs.nixlore.dev>
References: <407621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407621/commits/a4f0eb2ef1ef21e52022789fd7d224ec19a50afa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-pglock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-pglock/default.nix b/pkgs/development/python-modules/django-pglock/default.nix
index 16500e9515e4..6f6837c940f1 100644
--- a/pkgs/development/python-modules/django-pglock/default.nix
+++ b/pkgs/development/python-modules/django-pglock/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-pglock";
-  version = "1.7.1";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AmbitionEng";
     repo = "django-pglock";
     tag = version;
-    hash = "sha256-WbifapA2A0grxePozwDSPzREIzmgBV+V5wpA9jeYfJ8=";
+    hash = "sha256-FKAIftHNpfGzED0nkrLv3gVhfS7lyqfwZ1mEKsw/Vc8=";
   };
 
   build-system = [ poetry-core ];
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   meta = {
     description = "Postgres advisory locks, table locks, and blocking lock management";
     homepage = "https://github.com/AmbitionEng/django-pglock";
-    changelog = "https://github.com/AmbitionEng/django-pglock/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/AmbitionEng/django-pglock/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jopejoe1 ];
   };
