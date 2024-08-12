From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python312Packages.pylutron: 0.2.13 -> 0.2.15
Date: Mon, 12 Aug 2024 21:35:03 +0000
Message-ID: <334241.patch.193a32d75dec@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/193a32d75decd5303010b4a461bf0880c28e7e8a
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thecynic/pylutron/releases/tag/0.2.14
https://github.com/thecynic/pylutron/releases/tag/0.2.15
---
 pkgs/development/python-modules/pylutron/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylutron/default.nix b/pkgs/development/python-modules/pylutron/default.nix
index 5bbc8577b89a..f051004a490c 100644
--- a/pkgs/development/python-modules/pylutron/default.nix
+++ b/pkgs/development/python-modules/pylutron/default.nix
@@ -29,7 +29,10 @@ buildPythonPackage rec {
     description = "Python library for controlling a Lutron RadioRA 2 system";
     homepage = "https://github.com/thecynic/pylutron";
     changelog = "https://github.com/thecynic/pylutron/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = with licenses; [
+      mit
+      psfl
+    ];
     maintainers = with maintainers; [ fab ];
   };
 }
