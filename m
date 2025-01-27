From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python312Packages.falcon: fix build
Date: Mon, 27 Jan 2025 09:03:29 +0000
Message-ID: <377253.patch.8e7019af7120@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/8e7019af712033c137fcca241671139640f942b4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/falcon/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 0401542063a7..46c72637192c 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -17,7 +17,6 @@
   msgpack,
   mujson,
   orjson,
-  pytest-asyncio,
   pytest7CheckHook,
   pyyaml,
   rapidjson,
@@ -65,7 +64,6 @@ buildPythonPackage rec {
     orjson
 
     # ASGI specific
-    pytest-asyncio
     aiofiles
     httpx
     uvicorn
