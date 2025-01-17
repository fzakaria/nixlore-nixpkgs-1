From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.python-otbr-api: fix build
Date: Fri, 17 Jan 2025 05:38:02 +0000
Message-ID: <374464.patch.51b5a56827d9@nixpkgs.nixlore.dev>
In-Reply-To: <374464@nixpkgs.nixlore.dev>
References: <374464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374464/commits/51b5a56827d96f80112a47688c6470828174c1ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-otbr-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
index 1df8ad5f9c00..ac723db320d5 100644
--- a/pkgs/development/python-modules/python-otbr-api/default.nix
+++ b/pkgs/development/python-modules/python-otbr-api/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-irQ4QvpGIAYYKq0UqLuo7Nrnde905+GJFd4HkxsCDmQ=";
   };
 
-  build-setup = [ setuptools ];
+  build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
