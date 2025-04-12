From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.django-phonenumber-field: drop support for python 3.8
Date: Sat, 12 Apr 2025 21:20:59 +0000
Message-ID: <398218.patch.68dd7dfcff18@nixpkgs.nixlore.dev>
In-Reply-To: <398218@nixpkgs.nixlore.dev>
References: <398218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398218/commits/68dd7dfcff188e1d6874a58db57b6d8aabe6846d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 .../python-modules/django-phonenumber-field/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index d50081316486..0e1049c0ca29 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   version = "8.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "stefanfoulis";
