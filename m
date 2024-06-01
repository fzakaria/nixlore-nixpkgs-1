From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.optbdmaeAT: fixed build
Date: Sat, 01 Jun 2024 10:52:17 +0000
Message-ID: <316386.patch.93e3fd181fe0@nixpkgs.nixlore.dev>
In-Reply-To: <316386@nixpkgs.nixlore.dev>
References: <316386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316386/commits/93e3fd181fe0a2bb67191d3010d79d441ca5939d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..1aab518c6431 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -848,6 +848,7 @@ let
     "multibiplotGUI"
     "OligoSpecificitySystem"
     "onemap"
+    "optbdmaeAT"
     "paleoMAS"
     "pbatR"
     "PBSadmb"
