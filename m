From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.aioswitcher: update license
Date: Wed, 07 Aug 2024 10:02:57 +0000
Message-ID: <332965.patch.98ef1abfbe45@nixpkgs.nixlore.dev>
In-Reply-To: <332965@nixpkgs.nixlore.dev>
References: <332965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332965/commits/98ef1abfbe453e7115c27284d513798fdc671f8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 2.0.0 the license was changed from MIT to Apache 2.0
https://github.com/TomerFi/aioswitcher/commit/8bbd855d2b2533f9e0f121f3a74e0822b9478771
---
 pkgs/development/python-modules/aioswitcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index e8a5c4e3ba29..421e8ebc9b3c 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -75,7 +75,7 @@ buildPythonPackage rec {
     description = "Python module to interact with Switcher water heater";
     homepage = "https://github.com/TomerFi/aioswitcher";
     changelog = "https://github.com/TomerFi/aioswitcher/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
