From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.hypopg: 1.4.5 -> 1.4.6
Date: Fri, 11 Dec 2026 12:00:54 +0000
Message-ID: <600755.patch.5cad18d21d9a@nixpkgs.nixlore.dev>
In-Reply-To: <600755@nixpkgs.nixlore.dev>
References: <600755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600755/commits/5cad18d21d9ade4ce45246589d8ef32dc5f1b06d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211120054.VjqXtlIWPZGxyA0EE1oes9XLk_m31Af59Ew-wVkvvi0@z>

---
 pkgs/servers/sql/postgresql/ext/hypopg.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/hypopg.nix b/pkgs/servers/sql/postgresql/ext/hypopg.nix
index 6232afad33d5..a2719bc286aa 100644
--- a/pkgs/servers/sql/postgresql/ext/hypopg.nix
+++ b/pkgs/servers/sql/postgresql/ext/hypopg.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "hypopg";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "HypoPG";
     repo = "hypopg";
     tag = finalAttrs.version;
-    hash = "sha256-uxUHGBPLnSk59A4/EYQVIDqXa5zi0mCw2MX6jfZyAPY=";
+    hash = "sha256-9iCPT2RBq0QSSQ4GLQRlctjPD+QTQ7OCWhAk2tcNyik=";
   };
 
   passthru = {
