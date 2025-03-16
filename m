From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: fix build, pin go
Date: Sun, 16 Mar 2025 10:30:27 +0000
Message-ID: <390350.patch.6adbc18d0d64@nixpkgs.nixlore.dev>
In-Reply-To: <390350@nixpkgs.nixlore.dev>
References: <390350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390350/commits/6adbc18d0d64db6e20e9ae30a95b6950d43e1ed7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index 5088847950dd..7c56da71f81e 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo123Module,
   fetchFromGitHub,
   fetchYarnDeps,
   lib,
@@ -72,7 +72,7 @@ let
     dontFixup = true;
   });
 in
-buildGoModule {
+buildGo123Module {
   inherit
     pname
     src
