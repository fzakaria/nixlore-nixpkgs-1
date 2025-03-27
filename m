From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golines: add meta.mainProgram
Date: Thu, 27 Mar 2025 17:01:14 +0000
Message-ID: <393777.patch.d5267dda962f@nixpkgs.nixlore.dev>
In-Reply-To: <393777@nixpkgs.nixlore.dev>
References: <393777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393777/commits/d5267dda962fa807ee505228f39b93bf0c12a6e7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golines/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/golines/package.nix b/pkgs/by-name/go/golines/package.nix
index 1d30cf3b148a..2d341924e80b 100644
--- a/pkgs/by-name/go/golines/package.nix
+++ b/pkgs/by-name/go/golines/package.nix
@@ -22,5 +22,6 @@ buildGoModule rec {
     homepage = "https://github.com/segmentio/golines";
     license = licenses.mit;
     maintainers = with maintainers; [ meain ];
+    mainProgram = "golines";
   };
 }
