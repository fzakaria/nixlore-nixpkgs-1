From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry_4: 4.8.1 -> 4.9.1
Date: Thu, 17 Apr 2025 15:08:30 +0000
Message-ID: <399489.patch.cb29188a9eca@nixpkgs.nixlore.dev>
In-Reply-To: <399489@nixpkgs.nixlore.dev>
References: <399489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399489/commits/cb29188a9ecafb2ca054833fbe07101ddcbb47ad
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 9e648d2279a1..b9a125ad7120 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -9,9 +9,9 @@
 }:
 
 let
-  version_4 = "4.8.1";
+  version_4 = "4.9.1";
   version_3 = "3.8.7";
-  hash_4 = "sha256-JRQVUO5KsaGMmoC99cloW+hbFjgaFLNT3tqA29TVu34=";
+  hash_4 = "sha256-znxB827TFLAEfCeHrwBsmRlkZz1LVWsBFhjZANiIW/4=";
   hash_3 = "sha256-vRrk+Fs/7dZha3h7yI5NpMfd1xezesnigpFgTRCACZo=";
 in
 
