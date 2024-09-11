From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: mark broken.
Date: Wed, 11 Sep 2024 15:39:50 +0000
Message-ID: <341212.patch.f375272c1670@nixpkgs.nixlore.dev>
In-Reply-To: <341212@nixpkgs.nixlore.dev>
References: <341212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341212/commits/f375272c16700a9a667f6976c1c2d0f1cacdc2e3
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: issue #341043
---
 pkgs/by-name/op/openscad-unstable/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 4e3237a68292..a720fafe20d9 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -180,5 +180,6 @@ clangStdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ pca006132 raskin ];
     mainProgram = "openscad";
+    broken = true;  # https://github.com/NixOS/nixpkgs/issues/341043
   };
 }
