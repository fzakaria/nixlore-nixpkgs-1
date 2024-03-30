From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] fetchdarcs: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:19 +0000
Message-ID: <300286.patch.a2c095f47140@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/a2c095f4714051e1a59c3aeb96812c9bb416381a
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
