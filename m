From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] briar-desktop: fix license
Date: Sat, 05 Jul 2025 13:16:59 +0000
Message-ID: <422707.patch.a62b50e779b5@nixpkgs.nixlore.dev>
In-Reply-To: <422707@nixpkgs.nixlore.dev>
References: <422707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422707/commits/a62b50e779b5441ee8994594df78066e386cac38
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://code.briarproject.org/briar/briar-desktop/-/blob/main/LICENSE.md
---
 pkgs/by-name/br/briar-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index 3aa6ac2e5751..3f2e7fbf43aa 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     description = "Decentralized and secure messenger";
     mainProgram = "briar-desktop";
     homepage = "https://code.briarproject.org/briar/briar-desktop";
-    license = licenses.gpl3;
+    license = licenses.agpl3Plus;
     maintainers = with maintainers; [
       onny
       supinie
