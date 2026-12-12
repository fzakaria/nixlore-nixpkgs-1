From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nrf-ota: 0.4.0 -> 0.6.0
Date: Sat, 12 Dec 2026 14:37:53 +0000
Message-ID: <601379.patch.64ccb8fe6485@nixpkgs.nixlore.dev>
In-Reply-To: <601379@nixpkgs.nixlore.dev>
References: <601379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601379/commits/64ccb8fe64850e7721c098811dd951f7aefa9753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nrf-ota/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nrf-ota/default.nix b/pkgs/development/python-modules/nrf-ota/default.nix
index 787e4fb71a51..89ecf4af95b7 100644
--- a/pkgs/development/python-modules/nrf-ota/default.nix
+++ b/pkgs/development/python-modules/nrf-ota/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nrf-ota";
-  version = "0.4.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "nrf-ota";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l7mcwf0HZfzcTVitGwzEnD+RxC5/ujAsOgGyQFZZprE=";
+    hash = "sha256-+wgyogz0bdpVDqFdpFht2dlUlcC9i5nT0YMyiPkn/lw=";
   };
 
   build-system = [
