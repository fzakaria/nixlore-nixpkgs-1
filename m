From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xeol: limit platform support
Date: Wed, 22 May 2024 09:28:21 +0000
Message-ID: <313618.patch.a5acd098449b@nixpkgs.nixlore.dev>
In-Reply-To: <313618@nixpkgs.nixlore.dev>
References: <313618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313618/commits/a5acd098449bd6bef78ed7c1bb907f78798d8328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xe/xeol/package.nix b/pkgs/by-name/xe/xeol/package.nix
index 1cb653f1266e..6f3d17f3fce6 100644
--- a/pkgs/by-name/xe/xeol/package.nix
+++ b/pkgs/by-name/xe/xeol/package.nix
@@ -35,5 +35,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "xeol";
+    platforms = platforms.linux;
   };
 }
