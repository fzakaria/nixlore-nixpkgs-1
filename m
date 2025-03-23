From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] das: relax dash dependency
Date: Sun, 23 Mar 2025 17:41:13 +0000
Message-ID: <392456.patch.17aa70642262@nixpkgs.nixlore.dev>
In-Reply-To: <392456@nixpkgs.nixlore.dev>
References: <392456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392456/commits/17aa70642262296c25e54243521b7c241f6e60f8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/das/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
index df799889b301..fdda321b0990 100644
--- a/pkgs/by-name/da/das/package.nix
+++ b/pkgs/by-name/da/das/package.nix
@@ -17,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "dash"
     "defusedxml"
     "netaddr"
     "networkx"
