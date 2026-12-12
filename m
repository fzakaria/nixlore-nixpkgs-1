From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-lsp: 0.26.3 -> 0.26.11
Date: Sat, 12 Dec 2026 12:22:47 +0000
Message-ID: <601309.patch.e1346c368412@nixpkgs.nixlore.dev>
In-Reply-To: <601309@nixpkgs.nixlore.dev>
References: <601309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601309/commits/e1346c3684126f4feb315cf9939f765dc3bf91bc
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index dfb27a7e564d..6675ce662fd3 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -4165,10 +4165,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10b93m34plp7rssbvdcci2k1zqlranmrpgmygsch6c6fh1n8pll0";
+      sha256 = "0gaq685p1zizhsbax8gakraq46lhvy8m82v86688rzrpf9cg3j2c";
       type = "gem";
     };
-    version = "0.26.3";
+    version = "0.26.11";
   };
   ruby-lxc = {
     groups = [ "default" ];
