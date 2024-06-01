From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.soptdmaeA: fixed build
Date: Sat, 01 Jun 2024 18:43:41 +0000
Message-ID: <316489.patch.13a755b61838@nixpkgs.nixlore.dev>
In-Reply-To: <316489@nixpkgs.nixlore.dev>
References: <316489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316489/commits/13a755b61838474d4f699f25f262e34274a37862
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2b2d0ce17d26..bae759799d0d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -923,6 +923,7 @@ let
     "Simile"
     "SimpleTable"
     "SOLOMON"
+    "soptdmaeA"
     "soundecology"
     "spatsurv"
     "sqldf"
