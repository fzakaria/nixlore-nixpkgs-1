From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] rPackages.soptdmaeA: fixed build
Date: Mon, 27 May 2024 05:13:58 +0000
Message-ID: <315015.patch.13a755b61838@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015/commits/13a755b61838474d4f699f25f262e34274a37862
X-GitHub-Login: jbedo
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
