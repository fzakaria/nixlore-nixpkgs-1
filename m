From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapraid: run tests on `x86_64-darwin`
Date: Mon, 06 Jan 2025 02:41:55 +0000
Message-ID: <371331.patch.001bc7235060@nixpkgs.nixlore.dev>
In-Reply-To: <371331@nixpkgs.nixlore.dev>
References: <371331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371331/commits/001bc723506017321d9b27d85d8bb3263969e6c7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seem to run fine these days.
---
 pkgs/by-name/sn/snapraid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
index dfad444a3b71..0eae0f1a899d 100644
--- a/pkgs/by-name/sn/snapraid/package.nix
+++ b/pkgs/by-name/sn/snapraid/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   VERSION = version;
 
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  doCheck = true;
 
   nativeBuildInputs = [
     autoreconfHook
