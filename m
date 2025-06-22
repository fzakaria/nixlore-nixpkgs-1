From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] pass: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 05:00:22 +0000
Message-ID: <418916.patch.9b3dc31a6e68@nixpkgs.nixlore.dev>
In-Reply-To: <418916@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916/commits/9b3dc31a6e68e1ab834c36a14e77571e60b9e485
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index c9382cc05547..a7644ffe4126 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -197,6 +197,7 @@ stdenv.mkDerivation rec {
       tadfisher
       globin
       ma27
+      ryan4yin
     ];
     platforms = platforms.unix;
 
