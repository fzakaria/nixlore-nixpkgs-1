From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] libseccomp: remove loongarch64-linux from badPlatforms
Date: Sat, 19 Apr 2025 17:01:06 +0000
Message-ID: <400125.patch.c24eef17a843@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/c24eef17a84359f71efbb8a7363ae4d373a00c2b
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index edc8f5a17666..f3721858b2da 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     badPlatforms = [
       "alpha-linux"
-      "loongarch64-linux"
       "m68k-linux"
       "microblaze-linux"
       "microblazeel-linux"
