From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wings: unpin erlang
Date: Fri, 28 Mar 2025 06:36:35 +0000
Message-ID: <393906.patch.fa56092345cf@nixpkgs.nixlore.dev>
In-Reply-To: <393906@nixpkgs.nixlore.dev>
References: <393906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393906/commits/fa56092345cf2c92d99cf882bea203dec1d66e0e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now compatible with OTP 27
---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95710cfe6d55..1cd23798359f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17843,10 +17843,6 @@ with pkgs;
     libsoup = libsoup_3;
   };
 
-  wings = callPackage ../by-name/wi/wings/package.nix {
-    erlang = erlang_25;
-  };
-
   rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
     flutter = flutter324;
   };
