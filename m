From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] telegram-bot-api: 7.11 -> 8.0
Date: Sun, 25 Aug 2024 21:13:40 +0000
Message-ID: <337340.patch.1aa5a568a6a8@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/1aa5a568a6a86acb70126fbecda22e58b64855a3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-bot-api/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
index e87de1d53f5e..608a1104570e 100644
--- a/pkgs/by-name/te/telegram-bot-api/package.nix
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
-  version = "7.11";
+  version = "8.0";
 
   src = fetchFromGitHub {
-    repo = "telegram-bot-api";
     owner = "tdlib";
-    rev = "6d1b62b51bdc543c10f854aae751e160e5b7b9c5";
-    hash = "sha256-FLHAv9CQ90Jd2DnzQSRl5wHW6hnWUCz0Ap65Vjkgj0s=";
+    repo = "telegram-bot-api";
+    rev = "53e15345b04fcea73b415897f10d7543005044ce";
+    hash = "sha256-OnYoJM2f9+/W4m1Ew9nDQQ/Mk0NnGr1dL5jCvLAXc1c=";
     fetchSubmodules = true;
   };
 
