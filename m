From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.systemd: 0.1.2-unstable-2018-06-11 -> release-0.1.2
Date: Thu, 26 Jun 2025 18:07:39 +0000
Message-ID: <420302.patch.935671755bb2@nixpkgs.nixlore.dev>
In-Reply-To: <420302@nixpkgs.nixlore.dev>
References: <420302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420302/commits/935671755bb23f33574e7fb44a7e32fd13378024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
index 3aed6066798e..e27f7e1d8dd0 100644
--- a/pkgs/development/php-packages/systemd/default.nix
+++ b/pkgs/development/php-packages/systemd/default.nix
@@ -10,7 +10,7 @@
 
 buildPecl {
   pname = "systemd";
-  version = "0.1.2-unstable-2018-06-11";
+  version = "release-0.1.2";
 
   src = fetchFromGitHub {
     owner = "systemd";
