From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] balena-cli: remove unused darwinMinVersionHook
Date: Wed, 08 Jan 2025 10:25:02 +0000
Message-ID: <372092.patch.1cf444bcc129@nixpkgs.nixlore.dev>
In-Reply-To: <372092@nixpkgs.nixlore.dev>
References: <372092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372092/commits/1cf444bcc12914ceec774820c9eb23ff4fe23d20
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index f02f1c2a6031..fd6aafa22246 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -10,7 +10,6 @@
   udev,
   cctools,
   apple-sdk_12,
-  darwinMinVersionHook,
 }:
 
 buildNpmPackage rec {
