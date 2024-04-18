From: "binarious" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Update pkgs/by-name/ki/kiwitalk/package.nix
Date: Thu, 18 Apr 2024 10:40:06 +0000
Message-ID: <305026.patch.451223f7e7cd@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/451223f7e7cdad125d0b710c1d57ab8468a03b14
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marco Rebhan <me@dblsaiko.net>
---
 pkgs/by-name/ki/kiwitalk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
index aa3584710d91..443a7d842817 100644
--- a/pkgs/by-name/ki/kiwitalk/package.nix
+++ b/pkgs/by-name/ki/kiwitalk/package.nix
@@ -69,8 +69,8 @@ stdenv.mkDerivation rec {
       x86_64-linux = "sha256-wXpia1oXiXzGk+zpJzQq1Zee/LgZbGUaB70TGTfpZbQ=";
       aarch64-linux = "sha256-wmn0AiVpP6WwQcodlzCdj8O16536Sve/nzEGtLqlzlI=";
       i686-linux = lib.fakeHash;
-      x86_64-darwin = lib.fakeHash;
-      aarch64-darwin = lib.fakeHash;
+      x86_64-darwin = "sha256-bXtfd41doSi9EV+7swlwqUl1N/aAL2fM4CBHStCP+lI=";
+      aarch64-darwin = "sha256-VQg/2daHKSJpdN0KmtxcqExua6yfHaeK+srIJ12eXjA=";
     }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
   };
 
