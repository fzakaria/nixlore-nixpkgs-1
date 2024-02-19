From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2ffi: remove unused arg
Date: Mon, 19 Feb 2024 22:18:51 +0000
Message-ID: <290045.patch.3e19f5d62f7d@nixpkgs.nixlore.dev>
In-Reply-To: <290045@nixpkgs.nixlore.dev>
References: <290045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290045/commits/3e19f5d62f7dd0e83033c5b3fac9bc7f9b9f56b8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/c2ffi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
index c31c24016ad8..a24fb42c2a62 100644
--- a/pkgs/development/tools/misc/c2ffi/default.nix
+++ b/pkgs/development/tools/misc/c2ffi/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , fetchFromGitHub
 , cmake
 , llvmPackages_16
