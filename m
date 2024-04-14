From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackage.GNOSIS: add home
Date: Sun, 14 Apr 2024 20:06:45 +0000
Message-ID: <304100.patch.cde4c558e151@nixpkgs.nixlore.dev>
In-Reply-To: <304100@nixpkgs.nixlore.dev>
References: <304100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304100/commits/cde4c558e151fa706c6714bc970086733a95b48e
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3076ef6b60e3..1b955d2a70f2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -926,6 +926,7 @@ let
     "TIN"
     "cfdnakit"
     "CaDrA"
+    "GNOSIS"
     "TotalCopheneticIndex"
     "TreeDist"
     "biocthis"
