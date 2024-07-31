From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cron-descriptor: normalize pname
Date: Wed, 31 Jul 2024 09:41:25 +0000
Message-ID: <331241.patch.8abc62ae0c06@nixpkgs.nixlore.dev>
In-Reply-To: <331241@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241/commits/8abc62ae0c06d2fed583c685cee7d74c1173c72a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cron-descriptor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
index 1bdf20d76d98..acd22f975f46 100644
--- a/pkgs/development/python-modules/cron-descriptor/default.nix
+++ b/pkgs/development/python-modules/cron-descriptor/default.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "cron_descriptor";
+  pname = "cron-descriptor";
   version = "1.4.3";
   pyproject = true;
 
