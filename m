From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-leaflet: drop support for python 3.7-3.8
Date: Mon, 19 May 2025 12:46:48 +0000
Message-ID: <408707.patch.7610f15ab83b@nixpkgs.nixlore.dev>
In-Reply-To: <408707@nixpkgs.nixlore.dev>
References: <408707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408707/commits/7610f15ab83ba89e1d91c1c25962b8887e802511
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/development/python-modules/django-leaflet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
index 4ddb93f5bcee..d68a6f15d084 100644
--- a/pkgs/development/python-modules/django-leaflet/default.nix
+++ b/pkgs/development/python-modules/django-leaflet/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   version = "0.32.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "django_leaflet";
