From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-compose: 1.2.0 -> 1.3.0
Date: Sat, 11 Jan 2025 12:18:55 +0000
Message-ID: <372916.patch.883af52a2972@nixpkgs.nixlore.dev>
In-Reply-To: <372916@nixpkgs.nixlore.dev>
References: <372916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372916/commits/883af52a29726b1ce6363685187b1787924e6557
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/podman-compose/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
index c09713d62fbc..a50dfb78ceec 100644
--- a/pkgs/applications/virtualization/podman-compose/default.nix
+++ b/pkgs/applications/virtualization/podman-compose/default.nix
@@ -9,15 +9,15 @@
 }:
 
 buildPythonApplication rec {
-  version = "1.2.0";
+  version = "1.3.0";
   pname = "podman-compose";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "podman-compose";
     owner = "containers";
-    rev = "v${version}";
-    hash = "sha256-40RatexY/6eRfCodaiBeJpyt1sDUj2STSPL0gBECdRs=";
+    tag = "v${version}";
+    hash = "sha256-0k+vJwWYEXQ6zxkcvjxBv9cq8nIBS15F7ul5VwqYtys=";
   };
 
   build-system = [
