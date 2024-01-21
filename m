From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.django-two-factor-auth: refactor
Date: Sun, 21 Jan 2024 12:20:39 +0000
Message-ID: <282570.patch.e57d77498bbe@nixpkgs.nixlore.dev>
In-Reply-To: <282570@nixpkgs.nixlore.dev>
References: <282570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282570/commits/e57d77498bbe189a9bc0b4041cd1e170b589e97a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-two-factor-auth/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
index 1c00d971a585..dfb726a55b01 100644
--- a/pkgs/development/python-modules/django-two-factor-auth/default.nix
+++ b/pkgs/development/python-modules/django-two-factor-auth/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "django-two-factor-auth";
   version = "1.15.5";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
