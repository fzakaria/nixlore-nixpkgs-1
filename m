From: "vieta" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsh-completions: add licenses
Date: Wed, 22 May 2024 19:52:02 +0000
Message-ID: <313769.patch.4e8412889f48@nixpkgs.nixlore.dev>
In-Reply-To: <313769@nixpkgs.nixlore.dev>
References: <313769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313769/commits/4e8412889f48f84fabc79203ffcf1bb49d0522ea
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-completions/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-completions/default.nix b/pkgs/shells/zsh/zsh-completions/default.nix
index 1873c38fb9a1..a32d56bedd1f 100644
--- a/pkgs/shells/zsh/zsh-completions/default.nix
+++ b/pkgs/shells/zsh/zsh-completions/default.nix
@@ -22,8 +22,13 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Additional completion definitions for zsh";
     homepage = "https://github.com/zsh-users/zsh-completions";
-    license = lib.licenses.free;
-
+    license = with lib.licenses; [
+      asl20
+      bsd3
+      isc
+      mit
+      zsh
+    ];
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.olejorgenb ];
   };
