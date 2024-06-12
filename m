From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] boogie: lowercase pname
Date: Wed, 12 Jun 2024 04:43:16 +0000
Message-ID: <319219.patch.8cea94c9fab1@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/8cea94c9fab103d27af21d8e96b616bc7e062a31
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index e0514450ab83..7b85050f2d24 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -1,7 +1,7 @@
 { lib, buildDotnetModule, fetchFromGitHub, z3 }:
 
 buildDotnetModule rec {
-  pname = "Boogie";
+  pname = "boogie";
   version = "3.1.6";
 
   src = fetchFromGitHub {
