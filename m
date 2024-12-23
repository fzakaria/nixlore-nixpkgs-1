From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.asyncio-dgram: fix hash
Date: Mon, 23 Dec 2024 21:25:59 +0000
Message-ID: <367744.patch.e55ae8eff9f3@nixpkgs.nixlore.dev>
In-Reply-To: <367744@nixpkgs.nixlore.dev>
References: <367744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367744/commits/e55ae8eff9f3a34213793ed19081afef3ace78ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncio-dgram/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncio-dgram/default.nix b/pkgs/development/python-modules/asyncio-dgram/default.nix
index 5608a8632e47..e83eef581719 100644
--- a/pkgs/development/python-modules/asyncio-dgram/default.nix
+++ b/pkgs/development/python-modules/asyncio-dgram/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "jsbronder";
     repo = "asyncio-dgram";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Eb/9JtgPT2yOlfnn5Ox8M0kcQhSlRCuX8+Rq6amki8Q=";
+    hash = "sha256-9aO3xFmoR74uZSzxBPRVvz0QSW15TAdWEszLBX8AUR4=";
   };
 
   build-system = [ setuptools ];
