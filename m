From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libcutl: adopt
Date: Sun, 04 Aug 2024 14:39:04 +0000
Message-ID: <332257.patch.e4bd479a7f16@nixpkgs.nixlore.dev>
In-Reply-To: <332257@nixpkgs.nixlore.dev>
References: <332257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332257/commits/e4bd479a7f167ecf90459e9d97c4cc11563cc61f
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcutl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcutl/package.nix b/pkgs/by-name/li/libcutl/package.nix
index 9835b560eef2..b6620c955537 100644
--- a/pkgs/by-name/li/libcutl/package.nix
+++ b/pkgs/by-name/li/libcutl/package.nix
@@ -34,7 +34,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     homepage = "https://codesynthesis.com/projects/libcutl/";
     changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/log/";
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.xzfc ];
     license = lib.licenses.mit;
   };
 })
