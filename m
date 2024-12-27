From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.vld: 0.18.0-unstable-2024-08-22 -> 0.18.0
Date: Fri, 27 Dec 2024 20:10:21 +0000
Message-ID: <368635.patch.78f16e03f279@nixpkgs.nixlore.dev>
In-Reply-To: <368635@nixpkgs.nixlore.dev>
References: <368635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368635/commits/78f16e03f2791d1cd9f8a7b4f217733dd0c2435f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 3c7aaee8ae62..e363d3ff4168 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -6,7 +6,7 @@
 
 buildPecl {
   pname = "vld";
-  version = "0.18.0-unstable-2024-08-22";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "derickr";
