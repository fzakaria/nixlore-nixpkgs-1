From: "Al McElrath" <hello@yrns.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dict: use flex_2_5_35
Date: Sun, 22 Dec 2024 15:16:27 +0000
Message-ID: <367392.patch.18479b84b3e0@nixpkgs.nixlore.dev>
In-Reply-To: <367392@nixpkgs.nixlore.dev>
References: <367392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367392/commits/18479b84b3e035899b20390105f3494d8f5ca506
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27d706ce16a6..bc89b970eb6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11492,6 +11492,7 @@ with pkgs;
   };
 
   dict = callPackage ../servers/dict {
+    flex = flex_2_5_35;
     libmaa = callPackage ../servers/dict/libmaa.nix { };
   };
 
