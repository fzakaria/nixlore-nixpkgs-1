From: "Matt Leon" <ml@mattleon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/37] python3Packages.home-assistant-chip-core: 2024.3.2 -> 2024.5.2
Date: Wed, 05 Jun 2024 21:54:16 +0000
Message-ID: <317573.patch.08b13fe6f743@nixpkgs.nixlore.dev>
In-Reply-To: <317573@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573/commits/08b13fe6f7435cc2eae90aac12a420ac616e7a22
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  * https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.4.0
  * https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.4.1
  * https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.5.0
  * https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.5.1
  * https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.5.2
---
 .../python-modules/home-assistant-chip-core/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index f12f2e53592e..0c2c6fda5ed8 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "home-assistant-chip-core";
-  version = "2024.3.2";
+  version = "2024.5.2";
   format = "wheel";
 
   disabled = pythonOlder "3.7";
@@ -40,11 +40,11 @@ buildPythonPackage rec {
         {
           "aarch64-linux" = {
             name = "aarch64";
-            hash = "sha256-li+fmEikVnTAkgQnoiWjoZaVRwGRadTYuQySR5s8VB4=";
+            hash = "sha256-4C3KHmFbbpeWvmfwoVcc8kWRw22sGJMyDKsUGcbch6U=";
           };
           "x86_64-linux" = {
             name = "x86_64";
-            hash = "sha256-iUKtAz00qFklTW2ilUPGAWhpqDmnLb6D3Zdy1oHpQl0=";
+            hash = "sha256-n+Dn0vL0uUEvXsoKegSpJIG2jHbXSrYv2NhL+ZeVHrk=";
           };
         }
         .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
