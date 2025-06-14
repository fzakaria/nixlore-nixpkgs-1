From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pglive: 0.8.3 -> 0.9.0
Date: Sat, 14 Jun 2025 19:03:37 +0000
Message-ID: <416766.patch.2fc78bb4f6bc@nixpkgs.nixlore.dev>
In-Reply-To: <416766@nixpkgs.nixlore.dev>
References: <416766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416766/commits/2fc78bb4f6bc7c02395becf51d8af5cd44cb46e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pglive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
index bbdedb2590b7..44bec1217873 100644
--- a/pkgs/development/python-modules/pglive/default.nix
+++ b/pkgs/development/python-modules/pglive/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pglive";
-  version = "0.8.3";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domarm-comat";
     repo = "pglive";
     tag = "v${version}";
-    hash = "sha256-JZ/XfNtGGrlNY/NN+OrN9RlI3ZK/TFNP7SZxNaEm38A=";
+    hash = "sha256-mdqQoWH1FF19vnXqDizKjU8zFwyCiUok4AyDaWbjEPk=";
   };
 
   build-system = [
