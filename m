From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.tkImgR: fixed build
Date: Sat, 01 Jun 2024 10:59:02 +0000
Message-ID: <316389.patch.9cd6afe46b2e@nixpkgs.nixlore.dev>
In-Reply-To: <316389@nixpkgs.nixlore.dev>
References: <316389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316389/commits/9cd6afe46b2ef47a4b5183c3627f75e49e3835b2
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..63d21ad0b378 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -932,6 +932,7 @@ let
     "tcltk2"
     "TestScorer"
     "TIMP"
+    "tkImgR"
     "tkrplot"
     "tmap"
     "tspmeta"
