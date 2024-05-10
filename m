From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ustr: add sigmanificient to maintainers
Date: Fri, 10 May 2024 01:49:41 +0000
Message-ID: <310473.patch.e759bfedc357@nixpkgs.nixlore.dev>
In-Reply-To: <310473@nixpkgs.nixlore.dev>
References: <310473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310473/commits/e759bfedc3576309bbac3ae3245746f02e87a304
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ustr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ustr/default.nix b/pkgs/development/libraries/ustr/default.nix
index 598e5e7c76a1..1d56bed8ec8b 100644
--- a/pkgs/development/libraries/ustr/default.nix
+++ b/pkgs/development/libraries/ustr/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     description = "Micro String API for C language";
     mainProgram = "ustr-import";
     license = licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = platforms.linux;
   };
 }
