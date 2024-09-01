From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/49] python312Packages.aioswitcher: update license
Date: Sun, 01 Sep 2024 02:37:32 +0000
Message-ID: <338722.patch.2458c3dca92b@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/2458c3dca92b2346ad7ed7aa4b65968fb7d0fe6f
X-GitHub-Login: dotlambda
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
