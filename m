From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.akonadi: fix typo
Date: Mon, 03 Mar 2025 16:51:20 +0000
Message-ID: <386783.patch.d9ecff99f455@nixpkgs.nixlore.dev>
In-Reply-To: <386783@nixpkgs.nixlore.dev>
References: <386783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386783/commits/d9ecff99f45570ce06865a9d99b39c2a77dc7906
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index ea99a1cd697f..272395e46aba 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -56,10 +56,10 @@ mkKdeDerivation {
     ''
       mkdir -p $out/nix-support
     ''
-    ++ lib.optional (backend == "mysql") ''
+    + lib.optional (backend == "mysql") ''
       echo "${mariadb}" > $out/nix-support/depends
     ''
-    ++ lib.optional (backend == "postgres") ''
+    + lib.optional (backend == "postgres") ''
       echo "${postgresql}" > $out/nix-support/depends
     '';
 }
