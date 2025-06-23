From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-9front: 0-unstable-2025-04-12 -> 0-unstable-2025-06-14
Date: Mon, 23 Jun 2025 16:28:48 +0000
Message-ID: <419317.patch.54a76be590f5@nixpkgs.nixlore.dev>
In-Reply-To: <419317@nixpkgs.nixlore.dev>
References: <419317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419317/commits/54a76be590f5f1551df19a469becf50dd7de77eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index df50742c1d5b..5267ca133582 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "rc-9front";
-  version = "0-unstable-2025-04-12";
+  version = "0-unstable-2025-06-14";
 
   src = fetchFrom9Front {
     domain = "shithub.us";
     owner = "cinap_lenrek";
     repo = "rc";
-    rev = "ab2af6895d0e66aa9e5a94f77c2ba132c08f28d8";
-    hash = "sha256-hpBZsZ+I2dS79bS6lkXOgx+KPri7vQftTLwuPEnomhc=";
+    rev = "3e907e648d7263c159c604dc51aa8ca5d5fcd7f8";
+    hash = "sha256-XucMQXlGdMcs3piMKRgmQNhuirSQP9mKmXbfTWbuePg=";
   };
 
   strictDeps = true;
