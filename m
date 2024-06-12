From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] rPackages.optbdmaeAT: fixed build
Date: Wed, 12 Jun 2024 21:26:56 +0000
Message-ID: <319388.patch.93e3fd181fe0@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/93e3fd181fe0a2bb67191d3010d79d441ca5939d
X-GitHub-Login: Kupac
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
