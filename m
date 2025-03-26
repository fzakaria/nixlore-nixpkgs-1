From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix/default.nix: Unused parameter
Date: Wed, 26 Mar 2025 22:18:58 +0000
Message-ID: <393530.patch.e94780f9f592@nixpkgs.nixlore.dev>
In-Reply-To: <393530@nixpkgs.nixlore.dev>
References: <393530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393530/commits/e94780f9f592cc83a7720ce40f611e8665230eb5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 297e29419525..50716366c54e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   aws-sdk-cpp,
   boehmgc,
-  libgit2,
   callPackage,
   fetchFromGitHub,
   fetchpatch2,
