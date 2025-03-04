From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup! fluxviz: init at unstable-2024-11-08
Date: Tue, 04 Mar 2025 22:03:10 +0000
Message-ID: <387118.patch.f562651385de@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/f562651385defd625ccf35d2f49fd9c662bb55e8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxviz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxviz/package.nix b/pkgs/by-name/fl/fluxviz/package.nix
index ee97ef4663a5..3fb9557b4040 100644
--- a/pkgs/by-name/fl/fluxviz/package.nix
+++ b/pkgs/by-name/fl/fluxviz/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fluxvis";
-  version = "unstable-2024-11-08";
+  version = "1.0.0.alpha.4-unstable-2024-11-08";
   pyproject = true;
 
   src = fetchFromGitHub {
