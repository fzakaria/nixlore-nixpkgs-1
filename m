From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] rakudo: add prince213 to maintainers
Date: Wed, 14 May 2025 08:48:08 +0000
Message-ID: <406978.patch.a26654fb7194@nixpkgs.nixlore.dev>
In-Reply-To: <406978@nixpkgs.nixlore.dev>
References: <406978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406978/commits/a26654fb7194e791b51515c055ba285d90f6e5a1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
index ce69c2b8488d..643b7688572b 100644
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ b/pkgs/development/interpreters/rakudo/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       thoughtpolice
       sgo
+      prince213
     ];
   };
 }
