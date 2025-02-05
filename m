From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cloudflare: add marie and jemand771 to maintainers
Date: Wed, 05 Feb 2025 22:15:48 +0000
Message-ID: <379708.patch.4031bbdd0b88@nixpkgs.nixlore.dev>
In-Reply-To: <379708@nixpkgs.nixlore.dev>
References: <379708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379708/commits/4031bbdd0b8852f7b71bfb5956190ee7075f3390
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index dd81f6787387..e1e2fab76f90 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -48,7 +48,10 @@ buildPythonPackage rec {
     description = "Official Python library for the Cloudflare API";
     homepage = "https://github.com/cloudflare/cloudflare-python";
     changelog = "https://github.com/cloudflare/cloudflare-python/blob/${version}/CHANGELOG.md";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      marie
+      jemand771
+    ];
     license = lib.licenses.asl20;
   };
 }
