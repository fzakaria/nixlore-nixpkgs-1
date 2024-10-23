From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns: 1.9.1 -> 1.10.0
Date: Wed, 23 Oct 2024 19:48:44 +0000
Message-ID: <350772.patch.820f6d483dac@nixpkgs.nixlore.dev>
In-Reply-To: <350772@nixpkgs.nixlore.dev>
References: <350772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350772/commits/820f6d483dacfdab323accb4d31e58244facc030
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns/compare/v1.9.1...v1.10.0
---
 pkgs/tools/networking/octodns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index 42c8acf5618e..da33abb56736 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "octodns";
-  version = "1.9.1";
+  version = "1.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "octodns";
     repo = "octodns";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5EKa5G1rX/BRMMpGd861qTaACa2tBgNrKX52uJPV+N8=";
+    hash = "sha256-L3c4lYt/fgMctJFArc1XlR+hvpz10kcBcYYXajnNQr0=";
   };
 
   build-system = [
