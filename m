From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-bug: add maintainer: sudoforge
Date: Sat, 10 Aug 2024 04:10:27 +0000
Message-ID: <333599.patch.9c8feba16e82@nixpkgs.nixlore.dev>
In-Reply-To: <333599@nixpkgs.nixlore.dev>
References: <333599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333599/commits/9c8feba16e82d594473503daad5792045af038da
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-bug/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-bug/default.nix b/pkgs/applications/version-management/git-bug/default.nix
index 588ef81ced00..1724c984ed91 100644
--- a/pkgs/applications/version-management/git-bug/default.nix
+++ b/pkgs/applications/version-management/git-bug/default.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
     description = "Distributed bug tracker embedded in Git";
     homepage = "https://github.com/MichaelMure/git-bug";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ royneary DeeUnderscore ];
+    maintainers = with maintainers; [ royneary DeeUnderscore sudoforge ];
     mainProgram = "git-bug";
   };
 }
