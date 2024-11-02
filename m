From: "belamu" <nixpcks@612211124.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] signal-export: 3.2.0 -> 3.2.2
Date: Sat, 02 Nov 2024 10:56:15 +0000
Message-ID: <353086.patch.10f6d55b84ec@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086/commits/10f6d55b84ecd1c0475a00138bdc45dde5e8ee62
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes decryption with more key providers, namely the one from KDE
---
 pkgs/by-name/si/signal-export/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index 44120afa331e..003b2952bff4 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -6,13 +6,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "signal-export";
-  version = "3.2.0";
+  version = "3.2.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "signal_export";
-    hash = "sha256-b0oJXUbJ9545oVMXBcM4MFjK3U3RiAT1lv9NUu6gF04=";
+    hash = "sha256-QHTix56hdujxWr+pjCg6zu15tCB7YoDSzmNpWwWOHN0=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
