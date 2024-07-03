From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rcu: Fix hash
Date: Wed, 03 Jul 2024 13:01:10 +0000
Message-ID: <324336.patch.0c03a2584a3c@nixpkgs.nixlore.dev>
In-Reply-To: <324336@nixpkgs.nixlore.dev>
References: <324336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324336/commits/0c03a2584a3c3aa7a55888bd9be9d4ff61aee1fb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2024.001(p) had a small fixup. Getting the original src is still possible, but less convenient. Let's just give in this time.

(cherry picked from commit c2886beb5549f93042a09e0f42f3d9c67cb554ad)
---
 pkgs/by-name/rc/rcu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 1dec3ee94375..192b263d2b02 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
   src = let
     src-tarball = requireFile {
       name = "rcu-d${version}-source.tar.gz";
-      sha256 = "1njsfj4pfqh4c9gppkdlkkfba31v186wjz3zm94adhhpdwzx2ybb";
+      sha256 = "15559537bjrviq5n87yz4q6n3y3l3bwip8rxg34zf0w9zmr4zmqn";
       url = "http://www.davisr.me/projects/rcu/";
     };
   in runCommand "${src-tarball.name}-unpacked" {} ''
