From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] rPackages.loon_shiny: fixed build
Date: Wed, 12 Jun 2024 21:26:47 +0000
Message-ID: <319388.patch.fc7b24119760@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/fc7b241197602f306f01b24c7cced74afd76c4b5
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..abf440600edc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -832,6 +832,7 @@ let
     "logmult"
     "loon"
     "loon_ggplot"
+    "loon_shiny"
     "loon_tourr"
     "LS2Wstat"
     "MareyMap"
