From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.optrcdmaeAT: fixed build
Date: Sat, 01 Jun 2024 18:37:14 +0000
Message-ID: <316488.patch.f18485ab89e3@nixpkgs.nixlore.dev>
In-Reply-To: <316488@nixpkgs.nixlore.dev>
References: <316488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316488/commits/f18485ab89e30e763c54345cb76e3dca3cd2c415
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..9bca6592946a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -848,6 +848,7 @@ let
     "multibiplotGUI"
     "OligoSpecificitySystem"
     "onemap"
+    "optrcdmaeAT"
     "paleoMAS"
     "pbatR"
     "PBSadmb"
