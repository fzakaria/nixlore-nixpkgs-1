From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nitter: remove unused prevAttrs
Date: Sat, 28 Jun 2025 23:19:16 +0000
Message-ID: <420879.patch.56629ead4ce9@nixpkgs.nixlore.dev>
In-Reply-To: <420879@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879/commits/56629ead4ce9751b76e1f66d96bcb6e8fab5ee74
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index ab799efc01bc..0bea0894b609 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -6,7 +6,7 @@
   replaceVars,
   unstableGitUpdater,
 }:
-buildNimPackage (finalAttrs: prevAttrs: rec {
+buildNimPackage (finalAttrs: rec {
   date = "2025-05-01";
 
   pname = "nitter";
