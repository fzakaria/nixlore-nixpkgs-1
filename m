From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] Update revision for correct input validation on the access token
Date: Mon, 05 Aug 2024 04:07:12 +0000
Message-ID: <332392.patch.7d915ee01680@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/7d915ee016801a4744a7dcbc0d02d6b01447fda4
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/pkgs/openmesh/xnode/admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index cab4fdfbfedb..e7a1ba511172 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "2f44a5dea3323903e96519e013fe9022a7d449e8";
-    sha256 = "17hm66dk9bkx4267i5ilysn83r36ha0lllnf48zgcws7mxzhd6z6";
+    rev = "d75b6ac1f5bda1429437555e8996d3c6cf290ca7";
+    sha256 = "10dwga1fmlgd9gn6bh5w74zrd7r1q4saqzi5mj8p2673v9js85qj";
   };
 
   nativeBuildInputs = [
