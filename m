From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] fetchdarcs: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:06 +0000
Message-ID: <330756.patch.5ed14c7eb31b@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/5ed14c7eb31b5bc3049f3c6d8ae582076d02aafa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix
index 6073efec2815..722c1154418c 100644
--- a/pkgs/build-support/fetchdarcs/default.nix
+++ b/pkgs/build-support/fetchdarcs/default.nix
@@ -17,5 +17,7 @@ stdenvNoCC.mkDerivation {
   outputHash = sha256;
 
   inherit url rev context name;
+
+  meta.repository = [ url ];
 }
 )
