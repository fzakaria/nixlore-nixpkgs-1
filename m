From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normcap: unbreak by relaxing jeepney
Date: Tue, 22 Apr 2025 00:41:30 +0000
Message-ID: <400699.patch.226de203a673@nixpkgs.nixlore.dev>
In-Reply-To: <400699@nixpkgs.nixlore.dev>
References: <400699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400699/commits/226de203a67376528449761ba0912dbc47ee35e0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normcap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 29d8664ea2ce..c4c17deb190e 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -47,6 +47,7 @@ ps.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "jeepney"
     "shiboken6"
   ];
 
