From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcl: mark broken
Date: Tue, 21 Jan 2025 16:20:17 +0000
Message-ID: <375580.patch.c638f36f8f7c@nixpkgs.nixlore.dev>
In-Reply-To: <375580@nixpkgs.nixlore.dev>
References: <375580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375580/commits/c638f36f8f7ce34f2d6a216266eba556fe50aa90
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 600056072631..ba8c3023894d 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation rec {
     maintainers = lib.teams.lisp.members;
     license = licenses.gpl2;
     platforms = platforms.linux;
+    broken = true; # 2025-01-21; to check after 2.7.0 is tagged
   };
 }
