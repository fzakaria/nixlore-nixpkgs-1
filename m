From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] rPackages.soptdmaeA: fixed build
Date: Wed, 12 Jun 2024 21:27:18 +0000
Message-ID: <319388.patch.13a755b61838@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/13a755b61838474d4f699f25f262e34274a37862
X-GitHub-Login: Kupac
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
