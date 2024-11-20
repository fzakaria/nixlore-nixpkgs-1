From: "Phil Thompson" <34678+PhilT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepmenu: 1.4.2 -> 1.4.3
Date: Wed, 20 Nov 2024 09:55:13 +0000
Message-ID: <357520.patch.0e6764fa9d53@nixpkgs.nixlore.dev>
In-Reply-To: <357520@nixpkgs.nixlore.dev>
References: <357520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357520/commits/0e6764fa9d530031c33a410d7b4508104cb07ebb
X-GitHub-Login: PhilT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepmenu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keepmenu/package.nix b/pkgs/by-name/ke/keepmenu/package.nix
index e4591ca6df71..8b0c482a3bca 100644
--- a/pkgs/by-name/ke/keepmenu/package.nix
+++ b/pkgs/by-name/ke/keepmenu/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "keepmenu";
-  version = "1.4.2";
+  version = "1.4.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "firecat53";
     repo = "keepmenu";
     rev = version;
-    hash = "sha256-Kzt2RqyYvOWnbkflwTHzlnpUaruVQvdGys57DDpH9o8=";
+    hash = "sha256-dqHHupVJKrK+MWL44NXTzwu3CRKINoq4EcaM0+8xhu0=";
   };
 
   nativeBuildInputs = with python3Packages; [
