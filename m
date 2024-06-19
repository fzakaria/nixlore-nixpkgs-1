From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.diveR: fixed build
Date: Wed, 19 Jun 2024 13:24:04 +0000
Message-ID: <321027.patch.cfcf1f0b87a8@nixpkgs.nixlore.dev>
In-Reply-To: <321027@nixpkgs.nixlore.dev>
References: <321027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321027/commits/cfcf1f0b87a872ac32db7e5e54fe0c662961533f
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ef32f8b09c17..d4f87c19a080 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -800,6 +800,7 @@ let
     "DeducerSurvival"
     "DeducerText"
     "Demerelate"
+    "diveR"
     "dpa"
     "dynamicGraph"
     "EasyqpcR"
