From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-bin-unwrapped: 138.0.1-2 -> 138.0.3-1
Date: Thu, 22 May 2025 21:23:04 +0000
Message-ID: <409907.patch.46224b87aa72@nixpkgs.nixlore.dev>
In-Reply-To: <409907@nixpkgs.nixlore.dev>
References: <409907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409907/commits/46224b87aa722838f081ef1a877cef90a902c13e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d86f262ccee61f3e879429ac34a4ace86a77c44)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 3e18103e637f..b9f5ba1932e0 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -37,7 +37,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "138.0.1-2";
+  version = "138.0.3-1";
 in
 
 stdenv.mkDerivation {
@@ -47,9 +47,9 @@ stdenv.mkDerivation {
     url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        i686-linux = "sha256-sr4qnFpWubAsdBr18xLSMwBCkCX6JB0VnwiJxu4b+Dc=";
-        x86_64-linux = "sha256-BW8CirLL8YJl+aXwGWo3n3RN04LWs3ca4Isy5Krrjpg=";
-        aarch64-linux = "sha256-LLUQ87HcsnxYfTvniKIHVY+pqTWpdqN1a7gRQn3Ll7Y=";
+        i686-linux = "sha256-GlXMfSqG8z4pzGivjuEKhsL8fbkYH4feDOVtFCGLYxA=";
+        x86_64-linux = "sha256-Pi/KIimmQTpQeksKFyZLpss20Khti9Y4Dv2I45HfMHw=";
+        aarch64-linux = "sha256-9e8Cg5q74YT249AwzpqQzIWVtdDBvvOl7YnVGfcVWXY=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
