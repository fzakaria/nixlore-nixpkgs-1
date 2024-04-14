From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rPackages.CaDrA: add home
Date: Sun, 14 Apr 2024 20:06:44 +0000
Message-ID: <304100.patch.69fe0146e518@nixpkgs.nixlore.dev>
In-Reply-To: <304100@nixpkgs.nixlore.dev>
References: <304100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304100/commits/69fe0146e518e012ef52dfa9bfc1151b18589dbf
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 11a96a21fe81..3076ef6b60e3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -925,6 +925,7 @@ let
     "ShinyQuickStarter"
     "TIN"
     "cfdnakit"
+    "CaDrA"
     "TotalCopheneticIndex"
     "TreeDist"
     "biocthis"
