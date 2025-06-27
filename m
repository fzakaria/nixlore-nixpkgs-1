From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-postgres-partition: 0.1.1 -> 0.1.4
Date: Fri, 27 Jun 2025 15:13:26 +0000
Message-ID: <420558.patch.c50e1a905308@nixpkgs.nixlore.dev>
In-Reply-To: <420558@nixpkgs.nixlore.dev>
References: <420558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420558/commits/c50e1a90530859f2f5eae3e60bafd0c7102a5be8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-postgres-partition/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
index ad4069ab1e66..2fed632ab289 100644
--- a/pkgs/development/python-modules/django-postgres-partition/default.nix
+++ b/pkgs/development/python-modules/django-postgres-partition/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "django-postgres-partition";
-  version = "0.1.1";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "django_postgres_partition";
-    hash = "sha256-KUrgnfUXWyRerW4dqtVZO9bu5jHYnHcVOIg97w695RU=";
+    hash = "sha256-vyO4fplpFkkQBhhu52EGgjgyekgd8Q1Y7DpBTW5Drx8=";
   };
 
   build-system = [ setuptools ];
