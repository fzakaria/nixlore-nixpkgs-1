From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: update CVE_2024-39844 patch
Date: Wed, 03 Jul 2024 21:02:34 +0000
Message-ID: <324412.patch.a291727a292e@nixpkgs.nixlore.dev>
In-Reply-To: <324412@nixpkgs.nixlore.dev>
References: <324412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324412/commits/a291727a292eeea32ff60b29f328229d229134b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pre-disclosure URL went 404.

(cherry picked from commit bf1ecc9ed30f19be048ebcb323ad52651647b80e)
---
 pkgs/applications/networking/znc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 35ac2e921c43..60fdf00a2b3e 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchpatch2 {
       name = "CVE-2024-39844.patch";
-      url = "https://people.znc.in/~darthgandalf/dir/ymQgfvwiG54pPFqyv1U0pcvvj5PLz5.txt";
-      hash = "sha256-+WPlErDI4AR3UZL3P8IitFop1MBEa97pro57pr0/TZw=";
+      url = "https://github.com/znc/znc/commit/8cbf8d628174ddf23da680f3f117dc54da0eb06e.patch";
+      hash = "sha256-JeKirXReiCiNDUS9XodI0oHASg2mPDvQYtV6P4L0mHM=";
     })
   ];
 
