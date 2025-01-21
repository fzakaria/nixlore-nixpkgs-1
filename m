From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-24.11] meta information update of shadow
Date: Tue, 21 Jan 2025 18:56:22 +0000
Message-ID: <375617.patch.9bf977f90f33@nixpkgs.nixlore.dev>
In-Reply-To: <375617@nixpkgs.nixlore.dev>
References: <375617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375617/commits/9bf977f90f331e54201cd6b7da42f863e3935fc5
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 803376c2b3e7..e6e1dfe3fdd8 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
   disallowedReferences = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) stdenv.shellPackage;
 
   meta = with lib; {
-    homepage = "https://github.com/shadow-maint";
+    homepage = "https://github.com/shadow-maint/${pname}";
     description = "Suite containing authentication-related tools such as passwd and su";
     license = licenses.bsd3;
     platforms = platforms.linux;
