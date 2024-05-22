From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aeacus: limit platform support
Date: Wed, 22 May 2024 07:49:21 +0000
Message-ID: <313592.patch.69d5bc06b128@nixpkgs.nixlore.dev>
In-Reply-To: <313592@nixpkgs.nixlore.dev>
References: <313592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313592/commits/69d5bc06b128f2dd1503db4e542b988b5cc57111
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeacus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ae/aeacus/package.nix b/pkgs/by-name/ae/aeacus/package.nix
index d172e7c50177..91b858f7765b 100644
--- a/pkgs/by-name/ae/aeacus/package.nix
+++ b/pkgs/by-name/ae/aeacus/package.nix
@@ -31,5 +31,6 @@ buildGoModule rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "aeacus";
+    platforms = platforms.linux;
   };
 }
