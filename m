From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmh3: add sarahec as maintainer
Date: Mon, 05 May 2025 20:13:54 +0000
Message-ID: <404473.patch.1f0b6d0a8d14@nixpkgs.nixlore.dev>
In-Reply-To: <404473@nixpkgs.nixlore.dev>
References: <404473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404473/commits/1f0b6d0a8d141532e025c6c33e97f6807275b9bc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmh3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mmh3/default.nix b/pkgs/development/python-modules/mmh3/default.nix
index 33c90e5d9725..0917aa96b4d0 100644
--- a/pkgs/development/python-modules/mmh3/default.nix
+++ b/pkgs/development/python-modules/mmh3/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/hajimes/mmh3";
     changelog = "https://github.com/hajimes/mmh3/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.cc0;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.sarahec ];
   };
 }
