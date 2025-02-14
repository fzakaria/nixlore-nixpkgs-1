From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npth.meta.mainProgram: remove non-existent
Date: Fri, 14 Feb 2025 09:45:37 +0000
Message-ID: <381995.patch.a98bc598fbd9@nixpkgs.nixlore.dev>
In-Reply-To: <381995@nixpkgs.nixlore.dev>
References: <381995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381995/commits/a98bc598fbd9accdad41aff1d7a2adf716014452
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npth hasn't come with any executables since 1.7.

Fixes: f44a9f89a9eb ("npth: 1.6 -> 1.7")
---
 pkgs/by-name/np/npth/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/np/npth/package.nix b/pkgs/by-name/np/npth/package.nix
index 16e386e72143..646102b031a0 100644
--- a/pkgs/by-name/np/npth/package.nix
+++ b/pkgs/by-name/np/npth/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "New GNU Portable Threads Library";
-    mainProgram = "npth-config";
     longDescription = ''
       This is a library to provide the GNU Pth API and thus a non-preemptive
       threads implementation.
