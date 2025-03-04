From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! fluxviz: init at unstable-2024-11-08
Date: Tue, 04 Mar 2025 22:03:12 +0000
Message-ID: <387118.patch.565849d4bf76@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/565849d4bf76eb6b0897c2dac0d473d30177bdd7
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxvis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxvis/package.nix b/pkgs/by-name/fl/fluxvis/package.nix
index 3fb9557b4040..75ebbe45405e 100644
--- a/pkgs/by-name/fl/fluxvis/package.nix
+++ b/pkgs/by-name/fl/fluxvis/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "fluxvis";
   version = "1.0.0.alpha.4-unstable-2024-11-08";
   pyproject = true;
