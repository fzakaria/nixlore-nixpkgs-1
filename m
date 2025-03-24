From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix/default.nix: Unused parameter
Date: Mon, 24 Mar 2025 19:29:11 +0000
Message-ID: <392832.patch.c0df86f0ab74@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832/commits/c0df86f0ab7460fd64f5789f1b92d189eb16305d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index c5c5e4910ba7..373c2595074a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -3,7 +3,6 @@
 , stdenv
 , aws-sdk-cpp
 , boehmgc
-, libgit2
 , callPackage
 , fetchFromGitHub
 , fetchpatch2
