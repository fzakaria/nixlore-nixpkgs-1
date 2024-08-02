From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] primesieve: remove extra maintainers AndersonTorres and abbradar
Date: Fri, 02 Aug 2024 16:38:15 +0000
Message-ID: <331815.patch.0cbd10a94898@nixpkgs.nixlore.dev>
In-Reply-To: <331815@nixpkgs.nixlore.dev>
References: <331815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331815/commits/0cbd10a948988a22f544cf783a486a80637b2149
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because abbradar is retired.
---
 pkgs/by-name/pr/primesieve/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/primesieve/package.nix b/pkgs/by-name/pr/primesieve/package.nix
index 89032f34910a..e9e1d647cd83 100644
--- a/pkgs/by-name/pr/primesieve/package.nix
+++ b/pkgs/by-name/pr/primesieve/package.nix
@@ -50,12 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/kimwalisch/primesieve/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.bsd2;
     mainProgram = "primesieve";
-    maintainers =
-      lib.teams.sage.members
-      ++ (with lib.maintainers; [
-        abbradar
-        AndersonTorres
-      ]);
+    maintainers = lib.teams.sage.members;
     platforms = lib.platforms.unix;
   };
 })
