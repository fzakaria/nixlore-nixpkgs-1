From: "dtzitzon" <dtzitzon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix hash
Date: Thu, 06 Jun 2024 15:20:46 +0000
Message-ID: <317776.patch.ff2413753def@nixpkgs.nixlore.dev>
In-Reply-To: <317776@nixpkgs.nixlore.dev>
References: <317776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317776/commits/ff2413753def22cd1cd3ddf728f5d7bdf642536a
X-GitHub-Login: dtzitzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 2ed1d5602f0f..f4be0666a87a 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-e2CmJMD3AJoWuFYlBiGq/c3YXrjUS7AgYXtlJbhyYeQ=";
+    hash = "sha256-Ub/ofrHAL+0UhAUYdTZe6rIpgx0w0M7F2JoU+eQOmts=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
