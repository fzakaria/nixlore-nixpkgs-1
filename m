From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nitrokey-app: specify license
Date: Sun, 26 Nov 2023 10:31:37 +0000
Message-ID: <270097.patch.b1475566ff48@nixpkgs.nixlore.dev>
In-Reply-To: <270097@nixpkgs.nixlore.dev>
References: <270097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270097/commits/b1475566ff48625d5552029f0485c20b588a0c82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nitrokey-app/default.nix b/pkgs/tools/security/nitrokey-app/default.nix
index d48047a7b1c6..dd8dc363788e 100644
--- a/pkgs/tools/security/nitrokey-app/default.nix
+++ b/pkgs/tools/security/nitrokey-app/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
        See https://www.nitrokey.com/ for more information.
     '';
     homepage         = "https://github.com/Nitrokey/nitrokey-app";
-    license          = licenses.gpl3;
+    license          = licenses.gpl3Plus;
     maintainers      = with maintainers; [ kaiha panicgh ];
   };
 }
