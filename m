From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feroxbuster: limit platform support
Date: Wed, 22 May 2024 08:15:59 +0000
Message-ID: <313597.patch.6352ba186148@nixpkgs.nixlore.dev>
In-Reply-To: <313597@nixpkgs.nixlore.dev>
References: <313597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313597/commits/6352ba186148ab090993a50f8953ed3585ec8abe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/feroxbuster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
index 0459519c43f7..2e01182f8dfc 100644
--- a/pkgs/tools/security/feroxbuster/default.nix
+++ b/pkgs/tools/security/feroxbuster/default.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/epi052/feroxbuster/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     mainProgram = "feroxbuster";
   };
 }
