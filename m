From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ix: mark as broken
Date: Fri, 11 Apr 2025 14:18:44 +0000
Message-ID: <397949.patch.2151ef1e50c3@nixpkgs.nixlore.dev>
In-Reply-To: <397949@nixpkgs.nixlore.dev>
References: <397949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397949/commits/2151ef1e50c39520266252d0d2fc6c19b72cbc9f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ix/ix/package.nix b/pkgs/by-name/ix/ix/package.nix
index 93e4c68e7951..883f6df2fc38 100644
--- a/pkgs/by-name/ix/ix/package.nix
+++ b/pkgs/by-name/ix/ix/package.nix
@@ -34,6 +34,7 @@ resholve.mkDerivation {
   };
 
   meta = with lib; {
+    broken = true; # ix.io has been offline since 2023-12-10
     homepage = "http://ix.io";
     description = "Command line pastebin";
     maintainers = with maintainers; [ peterhoeg ];
