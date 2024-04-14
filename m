From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages.cfdnakit: add home
Date: Sun, 14 Apr 2024 20:06:43 +0000
Message-ID: <304100.patch.0a07843935a2@nixpkgs.nixlore.dev>
In-Reply-To: <304100@nixpkgs.nixlore.dev>
References: <304100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304100/commits/0a07843935a2a8156195f75e14484a1e704b27fd
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 096bfd6b1bdd..11a96a21fe81 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -924,6 +924,7 @@ let
     "Quartet"
     "ShinyQuickStarter"
     "TIN"
+    "cfdnakit"
     "TotalCopheneticIndex"
     "TreeDist"
     "biocthis"
