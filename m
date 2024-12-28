From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fs: re-add setuptools dependency
Date: Sat, 28 Dec 2024 16:32:35 +0000
Message-ID: <368857.patch.81522c2e588b@nixpkgs.nixlore.dev>
In-Reply-To: <368857@nixpkgs.nixlore.dev>
References: <368857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368857/commits/81522c2e588b9f2942931e73e07f9ac7cdd4abab
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index e36d8412ee20..f67bb186ab6f 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    setuptools
     six
     appdirs
     pytz
