From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.distributed: 2026.8.0 -> 2026.11.0
Date: Sat, 12 Dec 2026 11:24:13 +0000
Message-ID: <601262.patch.22843ff432a5@nixpkgs.nixlore.dev>
In-Reply-To: <601262@nixpkgs.nixlore.dev>
References: <601262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601262/commits/22843ff432a55e11a83abea2939a77263ab759f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/distributed/compare/2026.8.0...2026.11.0

Changelog: https://github.com/dask/distributed/releases/tag/2026.11.0
---
 pkgs/development/python-modules/distributed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index a464d4e73234..234caeace65c 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "distributed";
-  version = "2026.8.0";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "distributed";
     tag = finalAttrs.version;
-    hash = "sha256-Z7T/ik8GDnFESDl2OuvSGFo+SBcEY7gpVx31CoTTvao=";
+    hash = "sha256-y05+slIk/U2qUe7OsP1+CosiH6+u47ICCZZ4bSh5/l4=";
   };
 
   build-system = [
