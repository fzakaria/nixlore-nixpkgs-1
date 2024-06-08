From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flite: split outputs
Date: Sat, 08 Jun 2024 21:43:06 +0000
Message-ID: <318370.patch.995a987f3cab@nixpkgs.nixlore.dev>
In-Reply-To: <318370@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370/commits/995a987f3cab0819a92125a59e690b8bd69d7dea
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index feee1ecff3e0..f39e1257185a 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -16,6 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "flite";
   version = "2.2";
 
+  outputs = [
+    "bin"
+    "dev"
+    "lib"
+    "out"
+  ];
+
   src = fetchFromGitHub {
     owner = "festvox";
     repo = "flite";
