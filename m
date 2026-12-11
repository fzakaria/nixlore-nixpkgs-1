From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oelint-data: 1.6.1 -> 1.7.0
Date: Fri, 11 Dec 2026 21:23:39 +0000
Message-ID: <601029.patch.4f16dd3548f5@nixpkgs.nixlore.dev>
In-Reply-To: <601029@nixpkgs.nixlore.dev>
References: <601029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601029/commits/4f16dd3548f5b712ead7d00fba1e6cc8d569bade
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-data/releases/tag/1.7.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 7a1556c00f0cec4942911b7c8e6f442ce7790db6)
---
 pkgs/development/python-modules/oelint-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-data/default.nix b/pkgs/development/python-modules/oelint-data/default.nix
index e21fab5f0264..42e92981126b 100644
--- a/pkgs/development/python-modules/oelint-data/default.nix
+++ b/pkgs/development/python-modules/oelint-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-data";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-data";
     tag = finalAttrs.version;
-    hash = "sha256-JSZNxXlFCkD08ZPo2781ZL+VVzxAfpUBlh+vw/jKLe0=";
+    hash = "sha256-X3T6lMAfDoG+U2ri53Eiwi+Q+0SlKzni62IVPbd6HSw=";
   };
 
   build-system = [
