From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] echoip: fix version attribute
Date: Thu, 22 May 2025 22:13:35 +0000
Message-ID: <409921.patch.177135194d14@nixpkgs.nixlore.dev>
In-Reply-To: <409921@nixpkgs.nixlore.dev>
References: <409921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409921/commits/177135194d14ed28aa3d492a0235e53529a9482d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echoip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/echoip/package.nix b/pkgs/by-name/ec/echoip/package.nix
index 0b533cc7b3b2..33f8db77805d 100644
--- a/pkgs/by-name/ec/echoip/package.nix
+++ b/pkgs/by-name/ec/echoip/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule {
   pname = "echoip";
-  version = "unstable-2023-05-21";
+  version = "0-unstable-2023-05-21";
 
   src = fetchFromGitHub {
     owner = "mpolden";
