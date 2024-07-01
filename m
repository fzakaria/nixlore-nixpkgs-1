From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Mon, 01 Jul 2024 09:03:08 +0000
Message-ID: <323760.patch.5074598bf18d@nixpkgs.nixlore.dev>
In-Reply-To: <323760@nixpkgs.nixlore.dev>
References: <323760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323760/commits/5074598bf18db2dd42688a56153033efe6d5e9f6
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-
---
 pkgs/applications/networking/mailreaders/betterbird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/betterbird/default.nix b/pkgs/applications/networking/mailreaders/betterbird/default.nix
index a894202d55f9..d2a2421ab1e2 100644
--- a/pkgs/applications/networking/mailreaders/betterbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/betterbird/default.nix
@@ -36,7 +36,7 @@ let
       . ./external.sh
       rm external.sh
     '';
-    hash = "";
+    hash = "sha256-YfBwh6P16eQejfauu08QPnQDgWiPRVZb3zzDu+w3dLw=";
   };
 in ((buildMozillaMach {
   pname = "betterbird";
